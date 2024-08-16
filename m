From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Fri, 16 Aug 2024 22:52:00 +0000
Message-ID: <319772.rc1720429099@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720429099
X-GitHub-Login: SomeoneSerge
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

I usually do the `while ... done < <( subprocess without a subshell )` pattern, although I've been told some people prefer the subshell for whatever reason
