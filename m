From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: neovim treesitter grammar error
Date: Sun, 18 Aug 2024 15:37:52 +0000
Message-ID: <335422.rc1721004982@nixpkgs.nixlore.dev>
In-Reply-To: <335422.patch.7ef5fa437bfe@nixpkgs.nixlore.dev>
References: <335422@nixpkgs.nixlore.dev> <335422.patch.7ef5fa437bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335422#discussion_r1721004982
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -226,23 +226,6 @@ let
> [...]
> -          if [ -d "${grammar}/queries" ]; then
> -            echo "moving queries from standard queries dir"
> -            for file in "${grammar}/queries/"*; do
> -              ln -s "$file" "$out/queries/${name}/$(basename "$file")"
> -            done
> -          else
> -            echo "missing queries for ${name}"
> -          fi

If neovim isnt finding all of the ones packaged like this, we could leave this part in, assuming simply removing lines 231-236 fixes the issue

Id have to fix nixCats to accomodate but I have a plan for that so its fine with me regardless of what we do.
