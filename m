From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turnon: 2.3.1 -> 2.3.4
Date: Sun, 23 Feb 2025 16:22:17 +0000
Message-ID: <384547.patch.c32ee9b0bdf5@nixpkgs.nixlore.dev>
In-Reply-To: <384547@nixpkgs.nixlore.dev>
References: <384547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384547/commits/c32ee9b0bdf50152429b8a56b64098eda68643bc
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turnon: skipped network ping tests
---
 pkgs/by-name/tu/turnon/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index f297baccc013..3a582fd21167 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -13,17 +13,26 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "turnon";
-  version = "2.3.1";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "swsnr";
     repo = "turnon";
     rev = "v${version}";
-    hash = "sha256-Dl0uTPXy57W18WBxHpytL6Nq9tTrzYOdC3u1O4Dnm3w=";
+    hash = "sha256-eKJRyQMZOa/QRUW0VQ0EkXbJSMcYHfCC9wTs0YEB1yo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-EL7xLXtOzvitVMsDeMUcLR9hdvM2wjBZBEgJPJLanUE=";
+  cargoHash = "sha256-SjENjQjdg5Vrpd911QOcH9lmW7+BACaN4a/oGb2miI4=";
+
+  doCheck = true;
+
+  checkFlags = [
+    # Skipped due to "Permission denied (os error 13)"
+    "--skip=net::ping::tests::ping_loopback_ipv4"
+    "--skip=net::ping::tests::ping_loopback_ipv6"
+    "--skip=net::ping::tests::ping_with_timeout_unroutable"
+  ];
 
   nativeBuildInputs = [
     cairo
