From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Wed, 22 May 2024 19:18:47 +0000
Message-ID: <313539.rc1610529314@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1610120916@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1610120916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1610529314
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -634,6 +634,12 @@ stdenvNoCC.mkDerivation {
>      + optionalString ((targetPlatform ? gcc.cpu) && (isClang || !(targetPlatform.isDarwin && targetPlatform.isAarch64))) ''
>        echo "-mcpu=${targetPlatform.gcc.cpu}" >> $out/nix-support/cc-cflags-before

Yeah, that was my plan. Maybe add a couple warnings that the file is up for removal so that we can give people a buffer
