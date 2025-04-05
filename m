From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigil: wrap qt app properly and move to by-name
Date: Sat, 05 Apr 2025 18:55:22 +0000
Message-ID: <396355.c2781042535@nixpkgs.nixlore.dev>
In-Reply-To: <396355@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355#issuecomment-2781042535
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please enable on darwin, with this patch it works for me:
```diff
--- i/pkgs/by-name/si/sigil/package.nix
+++ w/pkgs/by-name/si/sigil/package.nix
@@ -43,10 +43,15 @@ stdenv.mkDerivation rec {
     sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
   '';

-  dontWrapQtApps = true;
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv bin/Sigil.app $out/Applications
+    # Prevent wrapping
+    chmod -x $out/Applications/Sigil.app/Contents/lib/*.dylib
+  '';

   preFixup = ''
-    wrapQtApp "$out/bin/sigil" --prefix PYTHONPATH : $PYTHONPATH
+    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
   '';

   meta = {
@@ -54,7 +59,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Sigil-Ebook/Sigil/";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ prince213 ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "sigil";
   };
 }
```
