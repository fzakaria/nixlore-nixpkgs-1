From: "Niklas Choinowski" <v3rm1n@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-menu: fix for pyhton3packages error
Date: Thu, 03 Apr 2025 11:22:05 +0000
Message-ID: <395731.patch.1e83e5308f28@nixpkgs.nixlore.dev>
In-Reply-To: <395731@nixpkgs.nixlore.dev>
References: <395731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395731/commits/1e83e5308f28ac939dbb5910701c16de9e8c3cb5
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitwarden-menu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
index 9b90e247f1b6..902fddb32297 100644
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ b/pkgs/applications/misc/bitwarden-menu/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   buildPythonApplication,
-  python3Packages,
   fetchPypi,
+  hatch-vcs,
+  hatchling,
   pynput,
   xdg-base-dirs,
 }:
@@ -18,7 +19,7 @@ buildPythonApplication rec {
     hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = [
     hatch-vcs
     hatchling
   ];
