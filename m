From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell-innovation: fix build on Linux
Date: Sat, 01 Feb 2025 20:43:13 +0000
Message-ID: <378425.rc1938342448@nixpkgs.nixlore.dev>
In-Reply-To: <378425.patch.af8d3a48cd2e@nixpkgs.nixlore.dev>
References: <378425@nixpkgs.nixlore.dev> <378425.patch.af8d3a48cd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378425#discussion_r1938342448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
> @@ -114,6 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ libtirpc ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libutil ];
>  
> +  env = {
> +    ${if stdenv.cc.isGNU then "NIX_CFLAGS_COMPILE" else null} = "-Wno-error";

Is this not an eval failure on other platforms? Also TBH just never treat warnings as errors. That's a developer setting.
