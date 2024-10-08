From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] corerad: add updateScript
Date: Tue, 08 Oct 2024 13:17:20 +0000
Message-ID: <347280.patch.4e6315a94441@nixpkgs.nixlore.dev>
In-Reply-To: <347280@nixpkgs.nixlore.dev>
References: <347280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347280/commits/4e6315a94441bb105c77e162781ec9d585bbe642
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/corerad/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
index fd6fee9a2a7c..b0a65f59189c 100644
--- a/pkgs/tools/networking/corerad/default.nix
+++ b/pkgs/tools/networking/corerad/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, gitUpdater }:
 
 buildGoModule rec {
   pname = "corerad";
@@ -21,8 +21,11 @@ buildGoModule rec {
     ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkTimestamp=$(<.gittagtime)"
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) corerad;
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      inherit (nixosTests) corerad;
+    };
   };
 
   meta = with lib; {
