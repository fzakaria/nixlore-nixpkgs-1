From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 14:47:24 +0000
Message-ID: <373924.rc1916788189@nixpkgs.nixlore.dev>
In-Reply-To: <373924.rc1915909569@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.rc1915909569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1916788189
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

I think switching this would be good as it is more aligned to the intent of the build and isLinux feels like a hack. It may also cut down the build time.

We should test to confirm that there aren't any strange surprises.
