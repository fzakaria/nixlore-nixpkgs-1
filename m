From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] toml11: 3.7.1 -> 3.8.1
Date: Thu, 28 Mar 2024 01:40:04 +0000
Message-ID: <299625.patch.fcda9896c097@nixpkgs.nixlore.dev>
In-Reply-To: <299625@nixpkgs.nixlore.dev>
References: <299625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299625/commits/fcda9896c0973ab2b46bf0b437a8583491b1f0f9
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ToruNiina/toml11/releases/tag/v3.8.0
https://github.com/ToruNiina/toml11/releases/tag/v3.8.1
---
 pkgs/development/libraries/toml11/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/toml11/default.nix b/pkgs/development/libraries/toml11/default.nix
index 641b72aa1e8c..e0190c2abf26 100644
--- a/pkgs/development/libraries/toml11/default.nix
+++ b/pkgs/development/libraries/toml11/default.nix
@@ -1,20 +1,33 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toml11";
-  version = "3.7.1";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "ToruNiina";
     repo = "toml11";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HnhXBvIjo1JXhp+hUQvjs83t5IBVbNN6o3ZGhB4WESQ=";
+    hash = "sha256-XgpsCv38J9k8Tsq71UdZpuhaVHK3/60IQycs9CeLssA=";
   };
 
+  patches = [
+    # remove the requirement of setting CXX_STANDARD -- see https://github.com/ToruNiina/toml11/issues/241
+    # (couldn't apply the commit that closed that issue because it came right after a cmake refactor,
+    # so revert the commit that introduced the problematic behavior instead)
+    (fetchpatch {
+      name = "remove-cxx-standard-requirement.patch";
+      url = "https://github.com/ToruNiina/toml11/commit/4c4e82866ecd042856b7123a83f80c0ad80a5e13.patch";
+      revert = true;
+      hash = "sha256-G+B4GibUvpSwosKxUa8UtQ6h3wNXAHnZySPkQoXGSTI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
