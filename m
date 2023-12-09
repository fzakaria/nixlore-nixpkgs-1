From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:46 +0000
Message-ID: <273058.patch.7d0f32206243@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/7d0f3220624320858d9702556da66c8f5b9e2fdb
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 133ff7c21c98..e20aa927173d 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -28,6 +28,11 @@ let
     '';
 
   };
+
+  libs = with xorg; [
+    libX11
+  ];
+
 in
 
 buildFHSEnv {
@@ -38,8 +43,7 @@ buildFHSEnv {
     decent-sampler
     freetype
     nghttp2
-    xorg.libX11
-  ];
+  ] ++ libs;
 
   runScript = "decent-sampler";
 
