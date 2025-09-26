From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Fri, 26 Sep 2025 17:55:51 +0000
Message-ID: <416165.rc2383101893@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2383101893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,546 @@
> [...]
> +          set -euo pipefail
> +
> +          ${lib.toShellVar "files" files}
> +
> +          ${lib.getExe (pkgs.python3.withPackages (py: [ py.configobj ]))} \
> +            ${./config_merge.py} \
> +            "''${files[@]}" | \
> +          install -D -m ${if cfg.allowConfigWrite then "600" else "400"} \

This should be really done with systemd-tmpfiles.
