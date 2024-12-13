From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Fri, 13 Dec 2024 20:57:16 +0000
Message-ID: <364325.rc1884534804@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1884385762@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1884385762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1884534804
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/update.sh b/pkgs/by-name/to/tone/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +if [[ "$new_version" == "$old_version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +cd ../../../..
> +update-source-version tone "${new_version//v/}"
> +"$(nix-build . -A tone.fetch-deps --no-out-link)" "$deps_file"

That's simpler and works!
