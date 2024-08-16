From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wstunnel: use versionCheckHook instead of testVersion
Date: Fri, 16 Aug 2024 18:58:28 +0000
Message-ID: <335185.patch.c85887e5180c@nixpkgs.nixlore.dev>
In-Reply-To: <335185@nixpkgs.nixlore.dev>
References: <335185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335185/commits/c85887e5180cea00b60879b252f13d7e8265831c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 4c829a01f92e..9e918039c14a 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -2,10 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  testers,
-  wstunnel,
   nixosTests,
   nix-update-script,
+  versionCheckHook,
 }:
 
 let
@@ -25,6 +24,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-gNx01LHIcAbedO2X/OwwnQWd9d0Qc6ahe84IRUyptcY=";
 
+  nativeBuildInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
   checkFlags = [
     # Tries to launch a test container
     "--skip=tcp::tests::test_proxy_connection"
@@ -34,7 +37,6 @@ rustPlatform.buildRustPackage {
   passthru = {
     updateScript = nix-update-script { };
     tests = {
-      version = testers.testVersion { package = wstunnel; };
       nixosTest = nixosTests.wstunnel;
     };
   };
