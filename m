From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 10:42:45 +0000
Message-ID: <362772.rc1877850421@nixpkgs.nixlore.dev>
In-Reply-To: <362772.rc1877298535@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.rc1877298535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877850421
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -127,15 +123,17 @@ stdenv.mkDerivation (finalAttrs: {
>        $out/bin/shadps4
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater {
> -    tagFormat = "v.*";
> -    tagPrefix = "v.";
> +  passthru = {
> +    tests.openorbis-example = nixosTests.shadps4;

The test already sets a `meta.platforms`, isn't that fine?

```
       error: Package ‘vm-test-run-shadps4-openorbis-example’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/nixos/lib/testing/run.nix:42 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```

Would prolly just make sure that the test's platform is always limited to Linux, in case Darwin support gets added to the package:

```diff
   meta = {
-    inherit (pkgs.shadps4.meta) maintainers platforms;
+    inherit (pkgs.shadps4.meta) maintainers;
+    # Linux VM test
+    platforms = lib.intersectLists lib.platforms.linux pkgs.shadps4.meta.platforms;
  };
```
