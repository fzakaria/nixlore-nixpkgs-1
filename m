From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] katriawm: add updateScript
Date: Mon, 13 May 2024 00:20:06 +0000
Message-ID: <311209.patch.d57ce05c498d@nixpkgs.nixlore.dev>
In-Reply-To: <311209@nixpkgs.nixlore.dev>
References: <311209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311209/commits/d57ce05c498d239b8f28df310688ce79393ce629
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katriawm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index 2a8df0bcf4ce..7e8817a9e87d 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -6,6 +6,7 @@
   libXft,
   libXrandr,
   pkg-config,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace pkg-config "$PKG_CONFIG"
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://www.uninformativ.de/git/katriawm.git/";
+    rev-prefix = "v";
+  };
+
   meta = {
     homepage = "https://www.uninformativ.de/git/katriawm/file/README.html";
     description = "A non-reparenting, dynamic window manager with decorations";
