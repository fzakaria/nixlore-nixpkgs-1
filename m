From: "Jeshua Lin" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adapted AUR's cozette PKGBUILD
Date: Sun, 05 Jan 2025 19:20:21 +0000
Message-ID: <371226.patch.5effd6403dbe@nixpkgs.nixlore.dev>
In-Reply-To: <371226@nixpkgs.nixlore.dev>
References: <371226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371226/commits/5effd6403dbe11a515f33033051c727614ba6c27
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index 38ac3c054cf5..20b853f7bf00 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -2,8 +2,18 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  fetchgit,
+  bdf2psf,
+  # zstd,
 }:
 
+let
+  aur = fetchgit {
+    url = "https://aur.archlinux.org/psf-cozette.git/";
+    rev = "1c0d5429310f21abf7dbfc358198f250d77fb0bd";
+    hash = "sha256-dZ+ayjR2tzUtjgN1peYBEcQgHIZE/K79IvWDBafP6eE=";
+  };
+in
 stdenvNoCC.mkDerivation rec {
   pname = "cozette";
   version = "1.25.2";
@@ -15,6 +25,23 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-LtZHbsma9EuegS349gQo4W+ZT8x+Vb3CD/5vRKjwkzc=";
   };
 
+  nativeBuildInputs = [ bdf2psf ];
+  # nativeBuildInputs = [ bdf2psf zstd ];
+
+  postBuild = ''
+    # Confine Powerline left divider symbols to strictly 6 pixels wide
+    awk -i inplace 'BEGIN { l=-128 } $1=="ENCODING"&&($2==57520||$2==57521||$2==57524) { l=FNR } l+4<FNR&&FNR<=l+17 { printf("%02X\n", and(lshift(strtonum("0x"$1), 1), 0xFF)); next; }{ print }' cozette.bdf
+    awk -i inplace 'BEGIN { l=-128 } $1=="ENCODING"&&($2==57520||$2==57521||$2==57524) { l=FNR } l+4<FNR&&FNR<=l+30 { printf("%04X\n", and(lshift(strtonum("0x"$1), 1), 0xFFFF)); next; }{ print }' cozette_hidpi.bdf
+
+    # Fix for bdf2psf limitation (See https://github.com/slavfox/Cozette/issues/122#issuecomment-2165328416)
+    sed -i -e 's/^BBX [2-8]/BBX 9/g' cozette_hidpi.bdf
+
+    bdf2psf --fb cozette.bdf ${bdf2psf}/share/bdf2psf/standard.equivalents ${aur}/codepoints.set 512 cozette6x13.psfu
+    bdf2psf --fb cozette_hidpi.bdf ${bdf2psf}/share/bdf2psf/standard.equivalents ${aur}/codepoints.set 512 cozette12x26.psfu
+    # zstd -f cozette6x13.psfu
+    # zstd -f cozette12x26.psfu
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -25,6 +52,9 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
 
+    install -Dm644 *.psfu -t "$out/share/consolefonts/"
+    # install -Dm644 *.psfu.zst -t "$out/share/consolefonts/"
+
     runHook postInstall
   '';
 
