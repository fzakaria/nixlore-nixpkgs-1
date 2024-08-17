From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Sat, 17 Aug 2024 21:54:10 +0000
Message-ID: <319772.rc1720838904@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1720427821@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1720427821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720838904
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,158 @@
> [...]
> +                    ${pkgs.glibc.bin}/bin/ldd "$1" | \
> +                    ${pkgs.gnugrep}/bin/grep '=>' | \
> +                    ${pkgs.gnused}/bin/sed "s/.* => //" | \
> +                    ${pkgs.gnused}/bin/sed "s/ (.*//") || exit 1
> +
> +            for file in $files; do
> +              if [ ! -f "$file" ]; then
> +                die "$file does not exist in the container filesystem"

Right, I guess I can grep for "not found" then. I don't love this poor man referential integrity check TBH.
