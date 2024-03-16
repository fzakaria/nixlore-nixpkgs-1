From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid include path with rapidcheck+cmake
Date: Sat, 16 Mar 2024 14:16:27 +0000
Message-ID: <296348.c2002000030@nixpkgs.nixlore.dev>
In-Reply-To: <296348@nixpkgs.nixlore.dev>
References: <296348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296348#issuecomment-2002000030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To debug this, you can move the outputs to the build directory using the following patch and then preserve them with `nix build .#rapidcheckPatched --keep-failed -L`:

```patch
--- a/rapidcheckPatched.nix
+++ b/rapidcheckPatched.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  postFixup = ''
+    cp -r "$out" outOutput
+    cp -r "$dev" devOutput
+  '';
+
   meta = with lib; {
     description = "A C++ framework for property based testing inspired by QuickCheck";
     inherit (finalAttrs.src.meta) homepage;
```

The build log will end with something like the following:

```
note: keeping build directory '/tmp/nix-build-rapidcheck-unstable-2023-12-14-patched.drv-2'
```

Then, to find the cycle, you can search for the `dev` output reference in the `out` tree:

```ShellSession
$ rg /nix/store/8jca2z8r3yiv1xgz8m5nbc2lf2wyb8nc-rapidcheck-unstable-2023-12-14-patched-dev  /tmp/nix-build-rapidcheck-unstable-2023-12-14-patched.drv-2/source/build/outOutput/
/tmp/nix-build-rapidcheck-unstable-2023-12-14-patched.drv-2/source/build/outOutput/share/rapidcheck/cmake/rapidcheckConfig.cmake
62:  INTERFACE_INCLUDE_DIRECTORIES "/nix/store/8jca2z8r3yiv1xgz8m5nbc2lf2wyb8nc-rapidcheck-unstable-2023-12-14-patched-dev/include"
```

Apparently, a cmake file referring to the `dev` output is responsible for the cycle, because it remained in `out`.

The solution is to either remove the reference (which would break builds since the reference is used to find headers), or move the cmake file to `dev` output.

We actually have a setup hook for that but it does not support cmake files in datadir, only in libdir:

https://github.com/NixOS/nixpkgs/blob/d89547b0e13ca2f72813ab27ef0d7a78faadfc9f/pkgs/build-support/setup-hooks/multiple-outputs.sh#L172
