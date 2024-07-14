From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: split outputs; modernize
Date: Sun, 14 Jul 2024 20:27:35 +0000
Message-ID: <326390.rc1677200225@nixpkgs.nixlore.dev>
In-Reply-To: <326390.rc1677005534@nixpkgs.nixlore.dev>
References: <326390@nixpkgs.nixlore.dev> <326390.rc1677005534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326390#discussion_r1677200225
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qpdf/default.nix b/pkgs/development/libraries/qpdf/default.nix
> @@ -47,6 +48,8 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    passthru.tests = {
> +    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
> +    version = testers.testVersion { package = finalAttrs.finalPackage; };

> thanks! i hadn't come across that yet

I'm glad you liked it! (I wrote it)
