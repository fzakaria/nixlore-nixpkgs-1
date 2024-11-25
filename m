From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 16:11:25 +0000
Message-ID: <358116.c2498445483@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2498445483
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared the build logs of "good" and "bad" `libgit2` fork. Looks like one of the closures is missing ... `grep`:
```diff
--- /dev/fd/63  2024-11-25 16:04:03.792107343 +0000
+++ /dev/fd/62  2024-11-25 16:04:03.792107343 +0000
@@ -1,12 +1,10 @@
+/<<NIX>>/cmake-3.30.5/nix-support/setup-hook: line 77: grep: command not found
...
 stripping (with command strip and flags -S) in  /<<NIX>>/libgit2-1.8.4-dev/lib
 checking for references to /private/tmp/nix-build-libgit2-1.8.4.drv-0/ in /<<NIX>>/libgit2-1.8.4...
 patching script interpreter paths in /<<NIX>>/libgit2-1.8.4
+/<<NIX>>/cmake-3.30.5/nix-support/setup-hook: line 189: grep: command not found
+/<<NIX>>/multiple-outputs.sh: line 201: grep: command not found
```
Looks like `darwin`'s `stdenv` lacks `grep`. That sounds bad.

The following workaround is enough to fix `gitstatus` build for me:
```diff
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, libgit2, ... }:
+{ fetchFromGitHub, libgit2, gnugrep, ... }:

 libgit2.overrideAttrs (oldAttrs: {
   cmakeFlags = oldAttrs.cmakeFlags ++ [
@@ -26,4 +26,6 @@ libgit2.overrideAttrs (oldAttrs: {
   doCheck = false;

   patches = [ ];
+
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gnugrep ];
 })
```
