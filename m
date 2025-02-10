From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-scan: install missing icons
Date: Mon, 10 Feb 2025 21:59:48 +0000
Message-ID: <381004.patch.f61ee035c460@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004/commits/f61ee035c46008e0ddbae7bcb08ed9bddc330108
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-scan/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/simple-scan/package.nix b/pkgs/by-name/si/simple-scan/package.nix
index 6ee79585d4a8..03059cf0ab0f 100644
--- a/pkgs/by-name/si/simple-scan/package.nix
+++ b/pkgs/by-name/si/simple-scan/package.nix
@@ -64,6 +64,11 @@ stdenv.mkDerivation rec {
     patchShebangs data/meson_compile_gschema.py
   '';
 
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/scalable/actions/
+    install -m 444 ../data/icons/scalable/actions/* $out/share/icons/hicolor/scalable/actions/
+  '';
+
   doCheck = true;
 
   passthru = {
