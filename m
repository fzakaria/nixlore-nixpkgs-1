From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coinlive: add versionCheckHook
Date: Tue, 03 Dec 2024 09:41:28 +0000
Message-ID: <361398.patch.c1ad9fc2f62e@nixpkgs.nixlore.dev>
In-Reply-To: <361398@nixpkgs.nixlore.dev>
References: <361398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361398/commits/c1ad9fc2f62e812058d4fb67c79d83ea820a3fdb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coinlive/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/coinlive/default.nix b/pkgs/tools/misc/coinlive/default.nix
index 498874ed5be9..a24ff65d45ca 100644
--- a/pkgs/tools/misc/coinlive/default.nix
+++ b/pkgs/tools/misc/coinlive/default.nix
@@ -6,6 +6,7 @@
   pkg-config,
   rustPlatform,
   Security,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,11 +32,15 @@ rustPlatform.buildRustPackage rec {
       Security
     ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   checkFlags = [
     # Test requires network access
     "--skip=utils::test_get_infos"
   ];
 
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Live cryptocurrency prices CLI";
     homepage = "https://github.com/mayeranalytics/coinlive";
