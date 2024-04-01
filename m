From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Mon, 01 Apr 2024 11:09:25 +0000
Message-ID: <299580.rc1546221426@nixpkgs.nixlore.dev>
In-Reply-To: <299580.rc1546058252@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev> <299580.rc1546058252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#discussion_r1546221426
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -196,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # nginx-http3 = useThisCurl nixosTests.nginx-http3;
>        nginx-http3 = nixosTests.nginx-http3;
>        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    } // lib.optionalAttrs (!stdenv.isDarwin && !stdenv.isx86_64) {

Boolean algebra is not easy :smile: .
