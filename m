From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 09:03:39 +0000
Message-ID: <358116.c2497333824@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2497333824
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect landed on a061b02a6fc13985524e3fb5bf1da25b950d42ef is the first bad commit `Revert "python{27,39,310,311,312,313,314}: use a bootstrap SDK on Darwin"`.

No idea how/why it affects the presence on static builds for `libgit2`. Perhaps the bootstrapped sdk has very different properties compared to the default one. /cc @emilazy

Reverting it against `master` fixes the `gitstatus` build. The whole revert:

```diff
$ git diff
$ diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 20c7c0c145ef..a7b34e3329d1 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -180,7 +180,7 @@ let
     darwin.apple_sdk.frameworks.Cocoa
   ] ++ optionals stdenv.hostPlatform.isDarwin [
     # Work around for ld64 crashes on x86_64-darwin. Remove once 11.0 becomes the default.
-    apple-sdk_11
+    (apple-sdk_11.override { enableBootstrap = true; })
   ] ++ optionals stdenv.hostPlatform.isMinGW [
     windows.dlfcn
     windows.mingw_w64_pthreads
```
