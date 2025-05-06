From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lon: wrap with git & nix-prefetch-git
Date: Tue, 06 May 2025 12:28:49 +0000
Message-ID: <404623.patch.dd5c6c50b249@nixpkgs.nixlore.dev>
In-Reply-To: <404623@nixpkgs.nixlore.dev>
References: <404623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404623/commits/dd5c6c50b2494cd16858958c6fae124dc7d9c0a4
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lon/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index 9e99925cb537..c4a38122e772 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -2,6 +2,9 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-prefetch-git,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,6 +23,17 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-cr1+WBlq/uuOVDIbgN5UhsQ0ISLDYOxyGRnQ6ntEH5w=";
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/lon --prefix PATH : ${
+      lib.makeBinPath [
+        nix-prefetch-git
+        gitMinimal
+      ]
+    }
+  '';
+
   meta = {
     description = "Lock & update Nix dependencies";
     homepage = "https://github.com/nikstur/lon";
