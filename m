From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brainflow: 5.12.1 -> 5.13.2
Date: Thu, 29 Aug 2024 20:51:38 +0000
Message-ID: <338265.patch.6b6892dbed2a@nixpkgs.nixlore.dev>
In-Reply-To: <338265@nixpkgs.nixlore.dev>
References: <338265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338265/commits/6b6892dbed2ad08d613c738fafe12ba86dfd66af
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brainflow/package.nix | 24 +++---------------------
 1 file changed, 3 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
index 0c7f03ec4aad..4f051c5dca94 100644
--- a/pkgs/by-name/br/brainflow/package.nix
+++ b/pkgs/by-name/br/brainflow/package.nix
@@ -18,34 +18,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "brainflow";
-  version = "5.12.1";
+  version = "5.13.2";
 
   src = fetchFromGitHub {
     owner = "brainflow-dev";
     repo = "brainflow";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-haQO03nkvLoXtFVe+C+yi+MwM0CFh6rLcLvU8fQ4k/w=";
+    hash = "sha256-1SP0X1KcnVB/HQkbYBZqSmLS3LZYvylPOP4pWm7oFu4=";
   };
 
-  patches = [
-    # All of these are PRs that were merged into the upstream repository and will be included in the next release
-    # These should be removed once the next version is released
-    (fetchpatch {
-      # Fixes a major issue that prevented the build from working at all (why was this not backported???)
-      url = "https://github.com/brainflow-dev/brainflow/commit/883b0cd08acb99d7b6e241e92fba2e9a363d17b1.patch";
-      hash = "sha256-QQd+BI3I65gfaNS/SKLjCoqbCwPCiTh+nh0tJAZM6hQ=";
-    })
-    (fetchpatch {
-      # Bumps the version of a python dependency that had a backwards-incompatible change
-      url = "https://github.com/brainflow-dev/brainflow/commit/ea23a6f0483ce4d6fdd7a82bace865356ee78d7f.patch";
-      hash = "sha256-dvMpxxRrnJQ9ADGagB1JhuoB9SNwn755wbHzW/3ECeo=";
-    })
-    (fetchpatch {
-      # Fixes an incorrect use of an environment variable during the build
-      url = "https://github.com/brainflow-dev/brainflow/commit/053b8c1253b686cbec49ab4adb47c9ee02d3f99a.patch";
-      hash = "sha256-Pfhe1ZvMagfVAGZqeWn1uHXgwlTtkOm+gyWuvC5/Sro=";
-    })
-  ];
+  patches = [ ];
 
   cmakeFlags = [
     (lib.cmakeBool "USE_LIBFTDI" useLibFTDI)
