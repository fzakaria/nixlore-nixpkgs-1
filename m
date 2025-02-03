From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell-innovation: fix build on Linux
Date: Mon, 03 Feb 2025 14:41:16 +0000
Message-ID: <378425.rc1939495712@nixpkgs.nixlore.dev>
In-Reply-To: <378425.rc1938342448@nixpkgs.nixlore.dev>
References: <378425@nixpkgs.nixlore.dev> <378425.rc1938342448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378425#discussion_r1939495712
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

``-Wno-error`` is a developer flag. It should not be set in prod builds as every little warning fails the build and with new gcc updates there are sometimes new ones and it is an incredible chore to fix those all on a distro level.
