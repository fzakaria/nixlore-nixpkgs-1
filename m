From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Mon, 01 Apr 2024 07:41:43 +0000
Message-ID: <299580.rc1546058252@nixpkgs.nixlore.dev>
In-Reply-To: <299580.patch.6ea5b5f2c557@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev> <299580.patch.6ea5b5f2c557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#discussion_r1546058252
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -196,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # nginx-http3 = useThisCurl nixosTests.nginx-http3;
>        nginx-http3 = nixosTests.nginx-http3;
>        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    } // lib.optionalAttrs (!stdenv.isDarwin && !stdenv.isx86_64) {

Is this right?  It removes the test on all Darwin platforms, and all x86_64 platforms.  Don't we want this?

```suggestion
    } // lib.optionalAttrs (!(stdenv.isDarwin && stdenv.isx86_64)) {
```

or the perhaps more difficult to get wrong

```suggestion
    } // lib.optionalAttrs (stdenv.hostPlatform.system != "x86_64-darwin") {
```
