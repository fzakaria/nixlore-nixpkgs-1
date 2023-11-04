From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: force build with go 1.20
Date: Sat, 04 Nov 2023 11:42:31 +0000
Message-ID: <265445.patch.29b2557347b7@nixpkgs.nixlore.dev>
In-Reply-To: <265445@nixpkgs.nixlore.dev>
References: <265445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265445/commits/29b2557347b7dfbe2b19e6c4eae57cb4872ae156
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gomplate/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
index e6a99d1eeae6..7a5df1067e0e 100644
--- a/pkgs/development/tools/gomplate/default.nix
+++ b/pkgs/development/tools/gomplate/default.nix
@@ -1,9 +1,16 @@
+# Gomplate 3.x does not build with go > 1.20.
+# Version 4 of gomplate (yet unreleased) should not have this issue.
+#
+# see https://github.com/hairyhenderson/gomplate/issues/1872
+
 { lib
-, buildGoModule
+#, buildGoModule
+, buildGo120Module
 , fetchFromGitHub
 }:
 
-buildGoModule rec {
+# buildGoModule rec {
+buildGo120Module rec {
   pname = "gomplate";
   version = "3.11.5";
 
