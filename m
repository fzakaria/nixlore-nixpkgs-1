From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sat, 23 Dec 2023 22:42:28 +0000
Message-ID: <276390.patch.40ac1fe85510@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390/commits/40ac1fe8551094b612da44f081435ab59e30c10a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 7703ff4abad4..442d8f0f9b43 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -2,7 +2,6 @@
 , callPackage
 , cargo
 , cargo-nextest
-, clang
 , lib
 , makeSetupHook
 , maturin
@@ -89,7 +88,7 @@
       };
     } ./maturin-build-hook.sh) {};
 
-    bindgenHook = callPackage ({}: makeSetupHook {
+    bindgenHook = callPackage ({ clang }: makeSetupHook {
       name = "rust-bindgen-hook";
       substitutions = {
         libclang = clang.cc.lib;
