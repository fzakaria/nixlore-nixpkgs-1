From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skypeexport: fix build against Boost >= 1.85
Date: Sat, 03 May 2025 19:16:42 +0000
Message-ID: <403990.patch.2545e768530d@nixpkgs.nixlore.dev>
In-Reply-To: <403990@nixpkgs.nixlore.dev>
References: <403990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403990/commits/2545e768530daee1521dcb83dc1913d412e1b42b
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypeexport/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sk/skypeexport/package.nix b/pkgs/by-name/sk/skypeexport/package.nix
index 0fa6e418d7bc..5ed838986f30 100644
--- a/pkgs/by-name/sk/skypeexport/package.nix
+++ b/pkgs/by-name/sk/skypeexport/package.nix
@@ -26,6 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # fix build against Boost >= 1.85
+  # https://github.com/Temptin/SkypeExport/pull/24
+  postPatch = ''
+    substituteInPlace src/SkypeExport/main.cpp \
+      --replace-fail \
+        '.leaf()' \
+        '.filename()'
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ boost ];
 
