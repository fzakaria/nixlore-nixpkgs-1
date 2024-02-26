From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.2 -> 1.0.3
Date: Mon, 26 Feb 2024 11:25:21 +0000
Message-ID: <284793.rc1502452434@nixpkgs.nixlore.dev>
In-Reply-To: <284793.patch.542b6bf2e82b@nixpkgs.nixlore.dev>
References: <284793@nixpkgs.nixlore.dev> <284793.patch.542b6bf2e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284793#discussion_r1502452434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -69,7 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      updateScript = nix-update-script { };
> -    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    tests = {
> +      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    } // lib.optionalAttrs (stdenv.hostPlatform.system != "aarch64-linux") {

```suggestion
    } // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
```
we only know which platforms work, so we should filter by that
