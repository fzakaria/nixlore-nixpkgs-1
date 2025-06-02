From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] maid: hardcode pname
Date: Mon, 02 Jun 2025 15:17:16 +0000
Message-ID: <413258.patch.1fb8693b14ce@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/1fb8693b14ce90f2a1fae0ec54ffba24cbef5c0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
index ed9ca9e3cab1..caf772e612d2 100644
--- a/pkgs/by-name/ma/maid/package.nix
+++ b/pkgs/by-name/ma/maid/package.nix
@@ -5,12 +5,12 @@
   lib,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "maid";
   gemdir = ./.;
   exes = [ "maid" ];
 
-  passthru.updateScript = bundlerUpdateScript pname;
+  passthru.updateScript = bundlerUpdateScript "maid";
 
   passthru.tests.run = callPackage ./test.nix { };
 
