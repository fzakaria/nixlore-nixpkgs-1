From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 28 Jun 2024 19:37:58 +0000
Message-ID: <311811.rc1659239446@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632408531@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632408531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1659239446
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> +  } (''
> +    execer(){
> +      local verdict="$1"
> +
> +      shift
> +
> +      for path in "$@"; do
> +        if [[ -e "$PWD/$path" ]]; then

Marking resolved since I've ~optimistically changed this in the latest push. Can always revisit if it goes awry in some case.
