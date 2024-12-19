From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.ucrtAarch64.zlib
Date: Thu, 19 Dec 2024 05:24:53 +0000
Message-ID: <366427.c2552816584@nixpkgs.nixlore.dev>
In-Reply-To: <366427@nixpkgs.nixlore.dev>
References: <366427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366427#issuecomment-2552816584
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch gets past the incorrect forced usage of gcc while still being compatible with the `pkgsCross.mingwW64` build.
```
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 47b038358a32..3c354d3c3fc1 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       "PREFIX=${stdenv.cc.targetPrefix}"
     ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      "CC=${lib.getExe stdenv.cc}"
       "-f"
       "win32/Makefile.gcc"
     ]
```
However, it now encounters this error message in the compilation:
```
       > win32/zlib1.rc:1:10: fatal error: 'winver.h' file not found
       >     1 | #include <winver.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > llvm-rc: Preprocessing failed.
       > make: *** [win32/Makefile.gcc:118: zlibrc.o] Error 1
       > make: *** Waiting for unfinished jobs....
```
A quick search for winver.h in my Nix store finds that it is present in 4 primary places - wine sources, MinGW headers, MinGW gcc folders, and MinGW `-dev` outputs. MinGW gcc folders include a copy of it at `sys-include/winver.h`. However, although it is present in the Aarch64 Windows builds of MinGW and MinGW headers, it is absent from any sort of standard include path for the CLang compiler.

@getchoo - I think you added the ucrtAarch64 target. Got any guidance for including the missing headers? I'm guessing they get folded into gcc somewhere in the build chain, but I don't know enough about the depths of the gcc or target bootstrapping to know how that gets done.
