From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] empty-epsilon: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:29:55 +0000
Message-ID: <601014.patch.a24ca8eca9fe@nixpkgs.nixlore.dev>
In-Reply-To: <601014@nixpkgs.nixlore.dev>
References: <601014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601014/commits/a24ca8eca9fe2f4de91af72db50e6928a1b79def
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empty-epsilon/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
index 092c19cf8d53..09494f2c435a 100644
--- a/pkgs/by-name/em/empty-epsilon/package.nix
+++ b/pkgs/by-name/em/empty-epsilon/package.nix
@@ -83,16 +83,21 @@ stdenv.mkDerivation {
     })
   ];
 
-  nativeBuildInputs = [ cmake ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3 # Script reference documentation
+  ];
   buildInputs = [
     serious-proton
     sfml
     glew
     libx11
-    python3
     glm_1_0_1
     SDL2
-    ninja
   ];
 
   cmakeFlags = [
