From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (python3Packages.)pwndbg: 2024.02.14 -> 2024.08.29
Date: Thu, 12 Sep 2024 11:51:10 +0000
Message-ID: <341367.patch.d4766c399a62@nixpkgs.nixlore.dev>
In-Reply-To: <341367@nixpkgs.nixlore.dev>
References: <341367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341367/commits/d4766c399a62b9c6a941b9e7571119feb5cec1e7
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwndbg/default.nix         | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
index 110fd273fbe1..f71117d7497a 100644
--- a/pkgs/development/python-modules/pwndbg/default.nix
+++ b/pkgs/development/python-modules/pwndbg/default.nix
@@ -19,33 +19,16 @@
   gdb-pt-dump,
   poetry-core,
 }:
-let
-  # The newest gdb-pt-dump is incompatible with pwndbg 2024.02.14.
-  # See https://github.com/martinradev/gdb-pt-dump/issues/29
-  gdb-pt-dump' = gdb-pt-dump.overrideAttrs (oldAttrs: {
-    version = "0-unstable-2023-11-11";
-
-    src = fetchFromGitHub {
-      inherit (oldAttrs.src) owner repo;
-      rev = "89ea252f6efc5d75eacca16fc17ff8966a389690";
-      hash = "sha256-i+SAcZ/kgfKstJnkyCVMh/lWtrJJOHTYoJH4tVfYHrE=";
-    };
-
-    # This revision relies on the package being imported from within GDB, which
-    # won't work with pythonImportsCheck.
-    pythonImportsCheck = [ ];
-  });
-in
 buildPythonPackage rec {
   pname = "pwndbg";
-  version = "2024.02.14";
+  version = "2024.08.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pwndbg";
     repo = "pwndbg";
     rev = version;
-    hash = "sha256-/pDo2J5EtpWWCurD7H34AlTlQi7WziIRRxHxGm3K2yk=";
+    hash = "sha256-mpkUEP0GBwOfbbpogupmDvCo8dkbSGy1YtH8T55rX9g=";
   };
 
   nativeBuildInputs = [
@@ -68,7 +51,7 @@ buildPythonPackage rec {
     tabulate
     typing-extensions
     unicorn
-    gdb-pt-dump'
+    gdb-pt-dump
   ];
 
   meta = {
