From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aaaa
Date: Sat, 06 Jul 2024 15:16:20 +0000
Message-ID: <325064.patch.e277c8f65ef9@nixpkgs.nixlore.dev>
In-Reply-To: <325064@nixpkgs.nixlore.dev>
References: <325064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325064/commits/e277c8f65ef95c3aa340b69eac62d45462adc5e4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stardust-xr-non-spatial-input/package.nix | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index b4c81c05cede..d9a6549e0d9f 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  applyPatches,
   rustPlatform,
   cmake,
   libGL,
@@ -18,18 +19,20 @@ rustPlatform.buildRustPackage {
   pname = "stardust-xr-non-spatial-input";
   version = "0-unstable-2024-06-01";
 
-  src = fetchFromGitHub {
-    owner = "stardustxr";
-    repo = "non-spatial-input";
-    rev = "42a23ba87322cf93602a81025f3ba1710d26dc1e";
-    hash = "sha256-W5oAv9R8GsSPna1B/7LsUnDy74dtqZlR0gvme4CFapU=";
+  # applyPatches needed so that the rust build system pulls the correct lockfile
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "stardustxr";
+      repo = "non-spatial-input";
+      rev = "5ac7f04f6876097aa8c3cf9af033d609a8a49944";
+      hash = "sha256-W2wujTlj3URCq85Li0iJtSPfTf3dn8kRJueGWZPsks8=";
+    };
+    patches = [
+      ./fix-cargo-lock.patch
+    ];
   };
 
-  patches = [
-    ./fix-cargo-lock.patch
-  ];
-
-  cargoHash = "sha256-AAe5WMqvne2WujZuGottWuZi9MORl/LiG2IYwB9XhHE=";
+  cargoHash = "sha256-uAJZx/WrkQG7UDCfn/OaYvRrT3EGsbjWX+BOJir6tDs=";
 
   nativeBuildInputs = [
     cmake
