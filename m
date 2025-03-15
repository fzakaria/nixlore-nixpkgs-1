From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-rs: 0.10.0 -> 0.11.0
Date: Sat, 15 Mar 2025 07:20:03 +0000
Message-ID: <390043.patch.ce57ceaf64cd@nixpkgs.nixlore.dev>
In-Reply-To: <390043@nixpkgs.nixlore.dev>
References: <390043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390043/commits/ce57ceaf64cdd49cb312ff7c7bfa791edcaa2ae0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bee-san/ares/compare/refs/tags/0.10.0...0.11.0

Changelog: https://github.com/bee-san/Ares/releases/tag/v0.11.0
---
 pkgs/by-name/ar/ares-rs/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/ares-rs/package.nix b/pkgs/by-name/ar/ares-rs/package.nix
index 1baa066de083..21e41d5b1aa6 100644
--- a/pkgs/by-name/ar/ares-rs/package.nix
+++ b/pkgs/by-name/ar/ares-rs/package.nix
@@ -8,19 +8,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ares-rs";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "bee-san";
     repo = "ares";
-    tag = "v${version}";
-    hash = "sha256-J+q7KeBthF9Wd08MNv0aHyLHgLUKg3mzQ8ic6+ashto=";
+    tag = version;
+    hash = "sha256-IsIastLIrPknaJcH8sb0plPme+VGvo9DeDIisTD4sRM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-K4qAUEVdi7OqpKAxyEMnKkGTuxSjrdE+UQaYosnUo70=";
+
+  cargoHash = "sha256-3L1LpmH96rYFB947sEhZcDK5g97zUgr2runjc1EYzZk=";
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ openssl ];
 
   env = {
@@ -30,7 +32,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Automated decoding of encrypted text without knowing the key or ciphers used";
     homepage = "https://github.com/bee-san/ares";
-    changelog = "https://github.com/bee-san/Ares/releases/tag/v${version}";
+    changelog = "https://github.com/bee-san/Ares/releases/tag/v${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "ares";
