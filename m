From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] criterion: remove "v" prefix from version of test derivation
Date: Mon, 10 Feb 2025 21:28:32 +0000
Message-ID: <380998.patch.c4ea434f1bc0@nixpkgs.nixlore.dev>
In-Reply-To: <380998@nixpkgs.nixlore.dev>
References: <380998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380998/commits/c4ea434f1bc038dce4764841f2bce65b23bf9e26
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version string must start with a digit per nixpkgs versioning guideline.
---
 pkgs/by-name/cr/criterion/tests/001-version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/criterion/tests/001-version.nix b/pkgs/by-name/cr/criterion/tests/001-version.nix
index 25a98b5a0c30..e9cf7278a370 100644
--- a/pkgs/by-name/cr/criterion/tests/001-version.nix
+++ b/pkgs/by-name/cr/criterion/tests/001-version.nix
@@ -5,7 +5,7 @@
 }:
 stdenv.mkDerivation rec {
   name = "version-tester";
-  version = "v${criterion.version}";
+  inherit (criterion) version;
   src = ./test_dummy.c;
 
   dontUnpack = true;
