From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sun, 28 Dec 2025 10:53:57 +0000
Message-ID: <416165.rc2649625807@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2383101893@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2383101893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2649625807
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

Hi, I had some time to ponder this and I don't think it is going to work. Fundamentally, the file can't be generated at build time since secrets need to be merged into it. That means

1. we can't use tmpfiles to generate a symlink into the store, since the file isn't in the store
2. we can't use tmpfiles to ensure a file with r/o bits exists, since we need to write it

Discussion on Matrix suggested ReadOnlyPaths= as an alternative, but as far as I can see that runs into the same issue.
