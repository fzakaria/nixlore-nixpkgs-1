From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sops: remove hardcoded golang version
Date: Thu, 20 Mar 2025 21:34:14 +0000
Message-ID: <391675.patch.f7fdd49f1b79@nixpkgs.nixlore.dev>
In-Reply-To: <391675@nixpkgs.nixlore.dev>
References: <391675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391675/commits/f7fdd49f1b79a9e340776c8b009cb1d1142cdc19
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sops/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 0b34ee99df23..a03f16303cc5 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
+  go_1_22,
   buildGo122Module,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
-
+let
+  go = go_1_22;
+in
 buildGo122Module rec {
   pname = "sops";
   version = "3.9.4";
@@ -20,9 +23,11 @@ buildGo122Module rec {
 
   vendorHash = "sha256-wxmSj3QaFChGE+/2my7Oe2mhprwi404izUxteecyggY=";
 
+  # sops Makefile runs "go mod tidy" on fly to update go.mod
+  # it needs internet access so we need to modify it manually instead
   postPatch = ''
     substituteInPlace go.mod \
-      --replace-fail "go 1.22" "go 1.22.7"
+      --replace-fail "go 1.22" "go ${go.version}"
   '';
 
   subPackages = [ "cmd/sops" ];
