From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Sat, 17 Aug 2024 21:55:10 +0000
Message-ID: <319772.rc1720839029@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1720429099@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1720429099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720839029
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,158 @@
> [...]
> +              if [ ! -f "$file" ]; then
> +                die "$file does not exist in the container filesystem"
> +              fi
> +            done
> +          }
> +
> +          check_directory_referential_integrity() {
> +            ${pkgs.findutils}/bin/find "$1" -type f -print0 | while read -d $'\0' file; do

No special reason, let me know if you think I should change it, but I am fine with both.
