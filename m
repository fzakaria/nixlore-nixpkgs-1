From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cutterPlugins.jsdec: 0.7.0 -> 0.8.0
Date: Sat, 17 May 2025 20:17:18 +0000
Message-ID: <408117.patch.685bceab6439@nixpkgs.nixlore.dev>
In-Reply-To: <408117@nixpkgs.nixlore.dev>
References: <408117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408117/commits/685bceab6439413301104b495d9c6ec1317ec02b
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rizin/jsdec.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/analysis/rizin/jsdec.nix b/pkgs/development/tools/analysis/rizin/jsdec.nix
index ba63e8f0209e..a6dbec600756 100644
--- a/pkgs/development/tools/analysis/rizin/jsdec.nix
+++ b/pkgs/development/tools/analysis/rizin/jsdec.nix
@@ -10,22 +10,24 @@
 }:
 
 let
+  version = "0.8.0";
+
   libquickjs = fetchFromGitHub {
-    owner = "frida";
+    owner = "quickjs-ng";
     repo = "quickjs";
-    rev = "c81f05c9859cea5f83a80057416a0c7affe9b876";
-    hash = "sha256-nAws0ae9kAwvCFcw/yR7XRMwU8EbHoq7kp7iBFpZEZc=";
+    tag = "v${version}";
+    hash = "sha256-o0Cpy+20EqNdNENaYlasJcKIGU7W4RYBcTMsQwFTUNc=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsdec";
-  version = "0.7.0";
+  version = version;
 
   src = fetchFromGitHub {
     owner = "rizinorg";
     repo = "jsdec";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-UuFA0YKH+0n4Ec3CTiSUFlKXMY4k+tooaEFJYrj6Law=";
+    rev = "v${version}";
+    hash = "sha256-Xc8FMKSGdjrp288u49R6YC0xiynwHeoZe2P/UqnfsFU=";
   };
 
   postUnpack = ''
