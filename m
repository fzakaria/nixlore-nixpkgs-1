From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-spellcheck: 0.14.0 -> 0.15.1
Date: Tue, 11 Feb 2025 02:54:55 +0000
Message-ID: <381043.patch.b7a65e85e59a@nixpkgs.nixlore.dev>
In-Reply-To: <381043@nixpkgs.nixlore.dev>
References: <381043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381043/commits/b7a65e85e59a65d33dd0594b91564e3e54c977f5
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-spellcheck/package.nix | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 0a0e6ec2ffd6..90d0a0bcbe96 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -2,28 +2,39 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-spellcheck";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "drahnr";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-NrtPV2bd9BuA1nnniIcth85gJQmFGy9LHdajqmW8j4Q=";
+    tag = "v${version}";
+    hash = "sha256-o4gvTF9Zb6bZ9443zos4bz37w3bXKumW2x425MM5/FY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-1bOEOZ1byVm9apCqR9zgESsgA9Z9TdFSondwzwOPfWI=";
+  cargoHash = "sha256-wEcHMzeSj/JO/ZBPmQAiHaixtOTCT2+rTd1LDCY9wqc=";
+
+  patches = [
+    # fixes compilation of tests
+    # https://github.com/drahnr/cargo-spellcheck/pull/342
+    (fetchpatch2 {
+      name = "fix-test-compilation.patch";
+      url = "https://github.com/drahnr/cargo-spellcheck/pull/342/commits/aed8f3ca7a50fae38a5c6e0b974ed9773cd6c659.patch";
+      hash = "sha256-840t8uPg0EiiVppmMT38C1P16vps7F+g0o313tzghjE=";
+    })
+  ];
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
   preCheck = "HOME=$(mktemp -d)";
 
   checkFlags = [
-    "--skip checker::hunspell::tests::hunspell_binding_is_sane"
+    "--skip=checker::hunspell::tests::hunspell_binding_is_sane"
   ];
 
   meta = with lib; {
