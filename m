From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux, spotify: remove snap.yaml file
Date: Wed, 10 Jul 2024 14:50:51 +0000
Message-ID: <326128.r2169416247@nixpkgs.nixlore.dev>
In-Reply-To: <326128@nixpkgs.nixlore.dev>
References: <326128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326128#pullrequestreview-2169416247
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that makes sense.

Could you also apply this:
```patch
--- a/pkgs/by-name/sk/skypeforlinux/package.nix
+++ b/pkgs/by-name/sk/skypeforlinux/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation {
   unpackPhase = ''
     runHook preUnpack
 
-    unsquashfs "$src" /meta/{'gui/*.desktop',snap.yaml} \
+    unsquashfs "$src" '/meta/gui/*.desktop' \
         /usr/share/{doc/skypeforlinux,'icons/hicolor/*/apps/skypeforlinux.png',kservices5,pixmaps,skypeforlinux}
     sourceRoot=squashfs-root
 

```
