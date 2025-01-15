From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 17:38:03 +0000
Message-ID: <373924.rc1917086953@nixpkgs.nixlore.dev>
In-Reply-To: <373924.rc1915909569@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.rc1915909569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1917086953
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

Okay, so maybe we want to copy it indiscriminately then?
