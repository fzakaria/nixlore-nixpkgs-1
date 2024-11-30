From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] runInLinuxVM: refactor vmRunCommand
Date: Sat, 30 Nov 2024 12:56:55 +0000
Message-ID: <360413.patch.58570e75d9bd@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413/commits/58570e75d9bddede2a854b0f7cb8df7f1818c541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it simpler to copy more files to xchg for the structuredAttrs
case in the next commit.
---
 pkgs/build-support/vm/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index e204a2b19543..bb9c2c7368ac 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -230,16 +230,15 @@ rec {
 
 
   vmRunCommand = qemuCommand: writeText "vm-run" ''
-    export > saved-env
+    ${coreutils}/bin/mkdir xchg
+    export > xchg/saved-env
+    PATH=${coreutils}/bin
+
     if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
       source "$NIX_ATTRS_SH_FILE"
     fi
     source $stdenv/setup
 
-    PATH=${coreutils}/bin
-    mkdir xchg
-    mv saved-env xchg/
-
     eval "$preVM"
 
     if [ "$enableParallelBuilding" = 1 ]; then
