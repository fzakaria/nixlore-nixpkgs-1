From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phraze: Add updateScript and version test
Date: Thu, 11 Jul 2024 14:15:51 +0000
Message-ID: <326324.patch.08f63deadbf0@nixpkgs.nixlore.dev>
In-Reply-To: <326324@nixpkgs.nixlore.dev>
References: <326324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326324/commits/08f63deadbf0d30de8fe4d8a804c58289365ad1b
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phraze/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
index 1ebd806bfc1d..bffa86e107ee 100644
--- a/pkgs/by-name/ph/phraze/package.nix
+++ b/pkgs/by-name/ph/phraze/package.nix
@@ -1,6 +1,9 @@
 {
   lib,
   fetchFromGitHub,
+  testers,
+  nix-update-script,
+  phraze,
   rustPlatform,
 }:
 
@@ -19,6 +22,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-kFk04YKDYiABWtild6aaP9H8gt/TuckOWRJE69dAXGU=";
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion { package = phraze; };
+    };
+  };
+
   meta = {
     description = "Generate random passphrases";
     homepage = "https://github.com/sts10/phraze";
