From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 05:19:10 +0000
Message-ID: <379858.rc1948408369@nixpkgs.nixlore.dev>
In-Reply-To: <379858.rc1948258502@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.rc1948258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948408369
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -36,13 +35,7 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -      zachcoyle
> -    ];
> -    platforms = [
> -      "x86_64-darwin"
> -      "aarch64-darwin"
> -    ];
> +    maintainers = with maintainers; [ steinybot zachcoyle ];
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];

I considered this, but it was changed _from_ `lib.platforms.darwin` in https://github.com/NixOS/nixpkgs/commit/e55eb3d376c05d2bc902506aa0c42c8eb8c06bcb#diff-e9cddb1ec8d2c67121f7529df3f0326832437dea4108f3640057e02053ad5227L36. I assumed it was because the other `-darwin` systems aren’t supported.
