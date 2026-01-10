From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 10 Jan 2026 21:14:05 +0000
Message-ID: <416165.rc2678988212@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2383101893@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2383101893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2678988212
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

tmpfiles is named unfortunated. It is about creating files and directories, not only temporary files.

Oh yeah, if we generate the file at runtime, we cannot use tmpfiles.
