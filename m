From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: neovim treesitter grammar error
Date: Sun, 18 Aug 2024 15:35:10 +0000
Message-ID: <335422.rc1721004597@nixpkgs.nixlore.dev>
In-Reply-To: <335422.patch.7ef5fa437bfe@nixpkgs.nixlore.dev>
References: <335422@nixpkgs.nixlore.dev> <335422.patch.7ef5fa437bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335422#discussion_r1721004597
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -226,23 +226,6 @@ let
> [...]
> -
> -        mkdir -p "$out/queries/${name}"
> -        if [ -d "${grammar}/queries/${name}" ]; then
> -          echo "moving queries from neovim queries dir"
> -          for file in "${grammar}/queries/${name}"*; do
> -            ln -s "$file" "$out/queries/${name}/$(basename "$file")"
> -          done
> -        else

Actually, I need feedback. What if we kept the part below here, but the part above here we skip that because it already finds those?
