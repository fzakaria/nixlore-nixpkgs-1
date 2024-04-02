From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.9.0.0 -> 4.10.0.0
Date: Tue, 02 Apr 2024 04:56:36 +0000
Message-ID: <266365.c2031083564@nixpkgs.nixlore.dev>
In-Reply-To: <266365@nixpkgs.nixlore.dev>
References: <266365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266365#issuecomment-2031083564
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.12.2.0 crashes for me on startup too. reported to [meganz/MEGAsync#915](https://github.com/meganz/MEGAsync/issues/915) (with no debug symbols).
> 
> 4.10.0.0 starts, I was able to log in, but it's stuck at fetching the files' list. I didn't see any crashdump.

Same here. 5.2.0.0 crashes for me as well.
And 4.11.0.0 also gets stuck at fetching the files list.

If one wants to fix #290949, one can do the following:

```diff
diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 79800a6c46ee..3e25f1d96f59 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -8,7 +8,6 @@
 , doxygen
 , fetchFromGitHub
 , ffmpeg
-, freeimage
 , libmediainfo
 , libraw
 , libsodium
@@ -98,7 +95,7 @@ mkDerivation rec {
     "--with-cryptopp"
     "--with-curl"
     "--with-ffmpeg"
-    "--with-freeimage"
+    "--without-freeimage"
     "--without-readline"
     "--without-termcap"
     "--with-sodium"
@@ -111,10 +108,10 @@ mkDerivation rec {
   '';

   preBuild = ''
-    qmake CONFIG+="release" MEGA.pro
+    qmake CONFIG+="nofreeimage release" MEGA.pro
     pushd MEGASync
       lrelease MEGASync.pro
-      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+=release
+      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+="nofreeimage release"
     popd
   '';
```

As long as one gets past the "fetching the files list".
