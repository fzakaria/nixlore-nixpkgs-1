From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actionlint: 1.7.6-> 1.7.7 Changelog: https://github.com/rhysd/actionlint/releases/tag/v1.7.7 Diff: https://github.com/rhysd/actionlint/compare/v1.7.6...v1.7.7
Date: Thu, 23 Jan 2025 10:21:58 +0000
Message-ID: <376066.patch.ba1ea0c7f83c@nixpkgs.nixlore.dev>
In-Reply-To: <376066@nixpkgs.nixlore.dev>
References: <376066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376066/commits/ba1ea0c7f83cdb684c57dfdcdcc90769878f8cf5
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actionlint/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index 7bdec394417b..72cda1076f42 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -9,23 +9,20 @@
   shellcheck,
 }:
 
-let
-  version = "1.7.6";
-in
-buildGoModule {
+buildGoModule rec {
   pname = "actionlint";
-  inherit version;
+  version = "1.7.7";
 
   subPackages = [ "cmd/actionlint" ];
 
   src = fetchFromGitHub {
     owner = "rhysd";
     repo = "actionlint";
-    rev = "v${version}";
-    hash = "sha256-NHmz+r7xO84eSQFBNwaI+ctzIgd014rRQtqvi8hOWPE=";
+    tag = "v${version}";
+    hash = "sha256-dmd6AWL96sG+Cb+CVtCUhaStfsx8qRnvpcB2OjfLenU=";
   };
 
-  vendorHash = "sha256-4hBIDrFOADGo3gsTRW8hjBYzmWRo/5yyoM7Ylv3KJBk=";
+  vendorHash = "sha256-4SkhMRDXHKYxKK3POqtti/esj2cqx0Dl92q/qzzaqH0=";
 
   nativeBuildInputs = [
     makeWrapper
