From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glasgow: simplify PDM_BUILD_SCM_VERSION
Date: Sat, 15 Feb 2025 16:52:23 +0000
Message-ID: <382355.patch.e509766da30d@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355/commits/e509766da30d71f161ef8e49cb7fd6455f0c34dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove one manual step when updating, we don't need to maintain the
commit counter, as discussed in the glasgow IRC channel.
---
 pkgs/by-name/gl/glasgow/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index ed41e2e22f30..2094b0078281 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -12,13 +12,13 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "glasgow";
   version = "0-unstable-2025-07-28";
-  # from `pdm show`
-  realVersion =
+  # Similar to `pdm show`, but without the commit counter
+  pdmVersion =
     let
       tag = builtins.elemAt (lib.splitString "-" version) 0;
       rev = lib.substring 0 7 src.rev;
     in
-    "${tag}.1.dev2611+g${rev}";
+    "${tag}.1.dev0+g${rev}";
   # the latest commit ID touching the `firmware` directory, can differ from rev!
   firmwareGitRev = "4fe35360";
 
@@ -77,7 +77,7 @@ python3.pkgs.buildPythonApplication rec {
     cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex
 
     cd software
-    export PDM_BUILD_SCM_VERSION="${realVersion}"
+    export PDM_BUILD_SCM_VERSION="${pdmVersion}"
   '';
 
   # installCheck tries to build_ext again
