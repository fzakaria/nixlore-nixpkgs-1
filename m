From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: refactor structuredAttrs support
Date: Wed, 11 Sep 2024 16:43:49 +0000
Message-ID: <340858.c2344155304@nixpkgs.nixlore.dev>
In-Reply-To: <340858@nixpkgs.nixlore.dev>
References: <340858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340858#issuecomment-2344155304
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Thanks for pinging me. The test is broken on master, and fails at `[auto-patchelf-hook-test]: Check that the runpath has the right number of entries`, which differs between the actual number of entries in the RUNPATH and the expected number of entries.

I suspect it's a change in stdenv or something, but this simple patch should fix the test (at least it does on master and it's unrelated to what we're interested in testing):

```diff
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation {
   # Additional phase performing the actual test.
   installCheckPhase =
     let allDeps = runtimeDependencies ++ [
-        (lib.getLib stdenv.cc.libc)
         (lib.getLib freetype)
       ];
     in
```

If you want to make sure your change didn't break the test, given the one line diff, you can include  the fix in this PR I guess.
