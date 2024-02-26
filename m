From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.2 -> 1.0.3
Date: Mon, 26 Feb 2024 11:37:47 +0000
Message-ID: <284793.rc1502475105@nixpkgs.nixlore.dev>
In-Reply-To: <284793.rc1502452434@nixpkgs.nixlore.dev>
References: <284793@nixpkgs.nixlore.dev> <284793.rc1502452434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284793#discussion_r1502475105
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

Also this just filters out the tests from this package, not actually disabling the test on x86_64-linux. The correct way would be to disable the test like https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix#L271 but since we likely want to keep the test on all platforms I think we can probably remove this condition again and just note for the time being that it fails on aarch64-linux and that is unrelated

/cc @nikstur
