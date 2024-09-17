From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: add passthru.binlore for passwd
Date: Tue, 17 Sep 2024 13:07:01 +0000
Message-ID: <342536.patch.fecf51f5c75f@nixpkgs.nixlore.dev>
In-Reply-To: <342536@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536/commits/fecf51f5c75f2362129d24cab6045e3334950175
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this Nix expression:

  let
    pkgs = import /path/to/nixpkgs { };
  in

  pkgs.resholve.writeScript "passwd-binlore-test" {
    inputs = [ pkgs.shadow ];
    interpreter = "${pkgs.lib.getExe pkgs.bash}";
    fix.passwd = true;
  } ''
    passwd --help
  ''

Before this change, that expression would fail to build because resholve
would think that passwd can execute its arguments. This commit fixes
that problem.

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/sh/shadow/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 4493416a5e43..e62784c4fb12 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -20,6 +20,7 @@
   withTcb ? lib.meta.availableOn stdenv.hostPlatform tcb,
   tcb,
   cmocka,
+  binlore,
 }:
 let
   glibc' =
@@ -142,6 +143,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
+    # Nothing in passwd --help or passwd’s man page mentions anything about
+    # passwd executing its arguments.
+    binlore.out = binlore.synthesize finalAttrs.finalPackage ''
+      execer cannot bin/passwd
+    '';
     shellPath = "/bin/nologin";
     tests = { inherit (nixosTests) shadow; };
     # Package the upstream system test framework for use in nixosTests
