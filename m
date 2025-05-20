From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 09:09:00 +0000
Message-ID: <407981.rc2097439578@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097439578
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +        script = ''
> +          mkdir --parents -- ${
> +            lib.escapeShellArgs [
> +              cfg.settings.root
> +              (builtins.dirOf cfg.settings.database)
> +            ]
> +          }

This should really use systemd tempfiles
see: https://search.nixos.org/options?channel=unstable&show=systemd.tmpfiles.settings&from=0&size=50&sort=relevance&type=packages&query=systemd.tmpfiles.settings
