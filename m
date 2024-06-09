From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sun, 09 Jun 2024 17:40:11 +0000
Message-ID: <309156.rc1632358340@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632358340
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,313 @@
> [...]
> +
> +    systemd.services.alist = {
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart =
> +        ''
> +          umask 0077
> +          mkdir -p ${cfg.dataDir}

`umask` can be set in the systemd configuration.

The `mkdir` is not required if using `workingDirectory` directive.
