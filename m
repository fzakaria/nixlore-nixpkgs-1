From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Thu, 02 May 2024 20:22:40 +0000
Message-ID: <279011.rc1588307461@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1557572954@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1557572954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1588307461
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +          ${lib.concatMapStringsSep "\n" (p: "ln -sf ${p} plugins/") cfg.plugins}
> +        '';
> +
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/gancio start";
> +          StateDirectory = cfg.user;
> +          WorkingDirectory = "/var/lib/${cfg.user}";
> +          LogsDirectory = cfg.user;

it's also logging to the console/journalctl with additional debug logs, but currently the logs directory is mandatory in production mode.
