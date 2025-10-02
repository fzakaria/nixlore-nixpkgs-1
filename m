From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Thu, 02 Oct 2025 09:43:20 +0000
Message-ID: <416165.rc2398048165@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2383101893@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2383101893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2398048165
X-GitHub-Login: strangeglyph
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

Can you elaborate? It's not a file that's meant to be temporary or one-off, as far as I can tell
