From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 16:16:12 +0000
Message-ID: <371835.rc1905715309@nixpkgs.nixlore.dev>
In-Reply-To: <371835.rc1905690539@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.rc1905690539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905715309
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
> @@ -66,18 +94,17 @@ if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "fals
>  fi
>  
>  if [[ -n "$flake" ]]; then
> -  echo >&2 "[WARN] Flake support in nixos-option is experimental and has known issues."

The known issues were from calling this in a subdir of the config flake as well as properly inferring `git+file://`. I think both were addressed in the v2 PR so (well, not having tested it, anyway) I don't know of any remaining issues.
