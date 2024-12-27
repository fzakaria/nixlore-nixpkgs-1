From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] famistudio: 4.2.1 -> 4.3.0
Date: Fri, 27 Dec 2024 19:04:54 +0000
Message-ID: <366804.rc1898674922@nixpkgs.nixlore.dev>
In-Reply-To: <366804.rc1895634511@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev> <366804.rc1895634511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804#discussion_r1898674922
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famistudio/update.sh b/pkgs/by-name/fa/famistudio/update.sh
> @@ -1,23 +1,8 @@
> [...]
> -if [[ "$1" != "--deps-only" ]]; then
> -    update-source-version famistudio "$new_version"
> -fi
> -
> -$(nix-build . -A famistudio.fetch-deps --no-out-link) "$deps_file"
> +prev_version=$(nix eval --raw -f. famistudio.version)
> +nix-update famistudio
> +[[ $(nix eval --raw -f. famistudio.version) == "$prev_version" ]] ||

Thanks, good to know this exists, it's much cleaner!
