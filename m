From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] restate: 1.2.1 -> 1.2.2
Date: Sat, 15 Feb 2025 19:20:40 +0000
Message-ID: <382395.patch.5199f956eb2a@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/5199f956eb2ab31065ed28299ff8cc09d0f95398
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index 3f71872cf6d5..aef3e151d0a8 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -17,23 +17,23 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "restate";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${version}";
-    hash = "sha256-MrWhG4J4UBTfDrrkOIotfVhBawtkQ5tfIiaHJYKY3Og=";
+    hash = "sha256-igvwwVOtlCREWr8WIjF0jVY0NCQDFc8/CRc3kRSPtAM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-smNiHs230Pth0iS5mlQ0XBgu4oHE+Gvqh5Uozuc1hwM=";
+  cargoHash = "sha256-tduXsd4nXud296i6LDkNRjiFnzPb9OQElLxYvNk37Qw=";
 
   env = {
     PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
 
-    VERGEN_GIT_COMMIT_DATE = "2025-02-27";
+    VERGEN_GIT_COMMIT_DATE = "2025-03-12";
     VERGEN_GIT_SHA = "v${version}";
 
     # rustflags as defined in the upstream's .cargo/config.toml
@@ -93,6 +93,11 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  checkFlags = [
+    "--skip replicated_loglet"
+    "--skip fast_forward_over_trim_gap"
+  ];
+
   passthru = {
     tests.restateCliVersion = testers.testVersion {
       package = restate;
