From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scmpuff: add runtime dependencies
Date: Tue, 14 May 2024 10:25:45 +0000
Message-ID: <311621.patch.ef6002b80566@nixpkgs.nixlore.dev>
In-Reply-To: <311621@nixpkgs.nixlore.dev>
References: <311621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311621/commits/ef6002b805662f74cd0bfa2fbf4e4e16e0419c9c
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/scmpuff/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/scmpuff/default.nix b/pkgs/applications/version-management/scmpuff/default.nix
index a94099e30478..fc6f3bdd03dd 100644
--- a/pkgs/applications/version-management/scmpuff/default.nix
+++ b/pkgs/applications/version-management/scmpuff/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, scmpuff }:
+{ lib, buildGoModule, fetchFromGitHub, testers, scmpuff, git, which }:
 
 buildGoModule rec {
   pname = "scmpuff";
@@ -20,6 +20,11 @@ buildGoModule rec {
     command = "scmpuff version";
   };
 
+  propagatedUserEnvPkgs = [
+    git
+    which
+  ];
+
   meta = with lib; {
     description = "Add numbered shortcuts to common git commands";
     homepage = "https://github.com/mroth/scmpuff";
