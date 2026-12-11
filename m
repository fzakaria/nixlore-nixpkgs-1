From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] plan9port-wayland: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:48 +0000
Message-ID: <600996.patch.ec3c7b2f3901@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/ec3c7b2f3901107c813ba30d50d0c0156638d30c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plan9port-wayland/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plan9port-wayland/package.nix b/pkgs/by-name/pl/plan9port-wayland/package.nix
index 041a9990210c..4464348b0906 100644
--- a/pkgs/by-name/pl/plan9port-wayland/package.nix
+++ b/pkgs/by-name/pl/plan9port-wayland/package.nix
@@ -38,10 +38,14 @@ stdenv.mkDerivation {
     EOF
   '';
 
-  nativeBuildInputs = [ ed ];
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    ed
     perl
     which
+  ];
+  buildInputs = [
     wayland
     libxkbcommon
   ];
