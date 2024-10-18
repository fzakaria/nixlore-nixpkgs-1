From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mimir: 2.13.0 -> 2.14.0
Date: Fri, 18 Oct 2024 14:11:43 +0000
Message-ID: <349544.patch.62fdd02bc437@nixpkgs.nixlore.dev>
In-Reply-To: <349544@nixpkgs.nixlore.dev>
References: <349544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349544/commits/62fdd02bc43748a1dbe91c395e4441065faf2169
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/mimir/releases/tag/mimir-2.14.0
---
 pkgs/servers/monitoring/mimir/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index 1656ec909ea6..521224bb7c22 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -1,15 +1,13 @@
-{ lib, buildGo122Module, fetchFromGitHub, nixosTests, nix-update-script }:
-# Does not build with Go 1.23
-# FIXME: check again for next release
-buildGo122Module rec {
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
+buildGoModule rec {
   pname = "mimir";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     rev = "${pname}-${version}";
     owner = "grafana";
     repo = pname;
-    hash = "sha256-XBCwc3jpLx8uj+UitFsoIAWVgC/2G8rgjOqrrLLyYdM=";
+    hash = "sha256-XALr755tFYaMnI913NCjwFPieedS00RXv4KhjXfOPfw=";
   };
 
   vendorHash = null;
