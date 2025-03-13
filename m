From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] firewalld: install applet and config for gui
Date: Thu, 13 Mar 2025 06:08:08 +0000
Message-ID: <389437.patch.dacd3b409bd0@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/dacd3b409bd0f74f67c8c407b5d7b2ad955b4a32
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 328c4171efe1..3f5fcf9f2d1c 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -110,6 +110,10 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  postInstall = lib.optionalString (!withGui) ''
+    rm $out/bin/firewall-{applet,config}
+  '';
+
   dontWrapGApps = true;
 
   preFixup = lib.optionalString withGui ''
