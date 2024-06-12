From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maturin: add updateScript
Date: Wed, 12 Jun 2024 00:16:30 +0000
Message-ID: <319173.patch.c64a719620b2@nixpkgs.nixlore.dev>
In-Reply-To: <319173@nixpkgs.nixlore.dev>
References: <319173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319173/commits/c64a719620b28462a7b6ae9b537f7d6c0aac4843
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maturin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index b80bfa29f4c6..64f5639dc851 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -7,6 +7,7 @@
   darwin,
   libiconv,
   testers,
+  nix-update-script,
   maturin,
 }:
 
@@ -36,6 +37,8 @@ rustPlatform.buildRustPackage rec {
       version = testers.testVersion { package = maturin; };
       pyo3 = callPackage ./pyo3-test { };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
