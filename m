From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Sat, 01 Jun 2024 02:28:04 +0000
Message-ID: <304409.rc1623097343@nixpkgs.nixlore.dev>
In-Reply-To: <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1623097343
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -32,6 +34,12 @@ llvmPackages.stdenv.mkDerivation rec {
>      ( cd ../test; python src/tester.py ../build/c3c test_suite )
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = c3c;
> +    command = "${lib.getExe c3c} --version";

```suggestion
    package = finalAttrs.finalPackage;
```
