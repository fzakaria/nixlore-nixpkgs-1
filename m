From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benthos: 4.27.0 -> 4.39.0
Date: Wed, 16 Oct 2024 08:32:49 +0000
Message-ID: <348980.patch.0824dcd654c9@nixpkgs.nixlore.dev>
In-Reply-To: <348980@nixpkgs.nixlore.dev>
References: <348980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348980/commits/0824dcd654c9e9fcf11dcf826fe5e4ca45b5e41c
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/benthos/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/benthos/default.nix b/pkgs/development/tools/benthos/default.nix
index 26c03f7fa658..4a9e153e6681 100644
--- a/pkgs/development/tools/benthos/default.nix
+++ b/pkgs/development/tools/benthos/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
 }:
 
 buildGoModule rec {
   pname = "benthos";
-  version = "4.27.0";
+  version = "4.39.0";
 
   src = fetchFromGitHub {
-    owner = "benthosdev";
+    owner = "redpanda-data";
     repo = "benthos";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Jswy4Ku/dxIEfC+jNjLXu/WW24enc4Qn0vrOHvNDVYQ=";
+    hash = "sha256-jHtG0pVvM4zSgHDuL2fmRAcKVR2eoXSBo0luvHLyPr8=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-6CVDhy29bIn19EgKbKDNTBWdy+i18g0oz/NxABcQ6QE=";
+  vendorHash = "sha256-LCw15Q/kr5XCoBAOyGVOCcD/FcqUodlYLETNsRbOeG8=";
 
   doCheck = false;
 
@@ -27,14 +28,14 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/benthosdev/benthos/v4/internal/cli.Version=${version}"
+    "-X github.com/redpanda-data/benthos/v4/internal/cli.Version=${version}"
   ];
 
   meta = with lib; {
     description = "Fancy stream processing made operationally mundane";
     mainProgram = "benthos";
     homepage = "https://www.benthos.dev";
-    changelog = "https://github.com/benthosdev/benthos/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/redpanda-data/benthos/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ sagikazarmark ];
   };
