From: "ian bierlich" <ian@bierlich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: fix dependency for digitally signing documents
Date: Thu, 20 Mar 2025 21:52:19 +0000
Message-ID: <391679.patch.2cb3ba6e30a5@nixpkgs.nixlore.dev>
In-Reply-To: <391679@nixpkgs.nixlore.dev>
References: <391679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391679/commits/2cb3ba6e30a564111b2bf5ac767c60a629b9eeb4
X-GitHub-Login: braack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 719eeb88bda6..878352ee473c 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -65,6 +65,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  preFixup = ''
+    patchelf $out/opt/masterpdfeditor/masterpdfeditor5 --add-needed libsmime3.so
+  '';
+
   meta = {
     description = "Master PDF Editor";
     homepage = "https://code-industry.net/free-pdf-editor/";
