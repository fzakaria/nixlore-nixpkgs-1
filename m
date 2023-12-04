From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc-wasm32: fix build
Date: Mon, 04 Dec 2023 21:20:08 +0000
Message-ID: <272131.patch.3b55be64a71b@nixpkgs.nixlore.dev>
In-Reply-To: <272131@nixpkgs.nixlore.dev>
References: <272131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272131/commits/3b55be64a71b6cb60d2ab44fab11f020c78aea1d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rust.config was never intended to exist, and has been removed.

Link: https://github.com/NixOS/nixpkgs/pull/271707#issuecomment-1838471170
Fixes: 973120823b58 ("lib.systems.elaborate: fix passing `rust` (more) (#271707)")
(cherry picked from commit a449e06d5fb1aa174ff5e6f7c429d2f02e1b5548)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7823422f132..9d2af4f48fda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16949,7 +16949,7 @@ with pkgs;
       targetPlatform = lib.systems.elaborate {
         # lib.systems.elaborate won't recognize "unknown" as the last component.
         config = "wasm32-unknown-wasi";
-        rust.config = "wasm32-unknown-unknown";
+        rust.rustcTarget = "wasm32-unknown-unknown";
       };
     };
   }).overrideAttrs (old: {
