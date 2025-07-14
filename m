From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/deluge: fix null coercion when using `delugePassword`
Date: Mon, 14 Jul 2025 00:02:51 +0000
Message-ID: <424537.rc2203637110@nixpkgs.nixlore.dev>
In-Reply-To: <424537.patch.c159284c0343@nixpkgs.nixlore.dev>
References: <424537@nixpkgs.nixlore.dev> <424537.patch.c159284c0343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424537#discussion_r2203637110
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -569,14 +569,17 @@ in
> [...]
> +        (
> +          config.services.prometheus.exporters.deluge.enable
> +          && config.services.prometheus.exporters.deluge.delugePasswordFile != null
> +        )
> +        {
> +          environment.etc."deluge-exporter/password".text = ''
> +            DELUGE_PASSWORD=${builtins.readFile config.services.prometheus.exporters.deluge.delugePasswordFile}
>            '';

This is unsafe because it stores the password unencrypted in the Nix store.

There is a common pattern in nixpkgs for password options: there will be a `password` option which is unsafe (and stores the password in the Nix store), and a `passwordFile` option which is safe because it configures the application to read from that path at runtime. Some modules skip the `password` option and just use `passwordFile`.

In the existing code, `system.activationScripts` is used precisely because this happens at runtime. When the system is activated (which includes every time the system boots), the `delugePasswordFile` is read and its contents are written to `/etc/deluge-exporter/password`. (This should probably be done in `/run`, but that's another story.)

This is good for two reasons: (1) the password is never stored in the Nix store, and (2) the password file doesn't even need to be present at build time. You could build your configuration on a system that doesn't have the password, and copy it to the system that does.

Your proposed code would require the password to be present at build time and includes the password in the Nix store. This is an unavoidable consequence of using `environment.etc` (or any build-time mechanism for that matter).

One way to improve upon credential handling in NixOS is to use systemd credentials. See [#364078](https://www.github.com/NixOS/nixpkgs/pull/364078) for an example (although read carefully, since there was a bug in the first version). This has several benefits, the main one being that you don't need to mess with activation scripts since you can (worst-case scenario) put something into `ExecStartPre`.
