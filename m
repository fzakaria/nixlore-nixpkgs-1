From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Tue, 19 Dec 2023 21:46:23 +0000
Message-ID: <273663.rc1431968271@nixpkgs.nixlore.dev>
In-Reply-To: <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1431968271
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -69,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    depsBuildBuild = [
>      pkg-config
> -  ];
> +  ] ++ lib.optionals (stdenv.hostPlatform.isMinGW) [ cmake ];

What's this for?
