From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwndbg: use pwntools beta version
Date: Sat, 09 Nov 2024 11:45:57 +0000
Message-ID: <354749.patch.4de2b91b1784@nixpkgs.nixlore.dev>
In-Reply-To: <354749@nixpkgs.nixlore.dev>
References: <354749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354749/commits/4de2b91b178417c6e7de0908a475e7ae51235378
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pwndbg/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
index f71117d7497a..e7a0ce25ae02 100644
--- a/pkgs/development/python-modules/pwndbg/default.nix
+++ b/pkgs/development/python-modules/pwndbg/default.nix
@@ -19,6 +19,19 @@
   gdb-pt-dump,
   poetry-core,
 }:
+let
+  # Fixes an issue when disassembling syscalls. Upstream also uses the beta
+  # version. See https://github.com/pwndbg/pwndbg/issues/2500.
+  pwntools-beta = pwntools.overrideAttrs (oldAttrs: rec {
+    version = "4.14.0beta1";
+    src = fetchFromGitHub {
+      owner = "Gallopsled";
+      repo = "pwntools";
+      rev = version;
+      sha256 = "sha256-hZ8wK5HtIKm3CbNpi6+q28H4YGzAL+34MI6b+YPLzzs=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "pwndbg";
   version = "2024.08.29";
@@ -41,7 +54,7 @@ buildPythonPackage rec {
     future
     ipython
     psutil
-    pwntools
+    pwntools-beta
     pycparser
     pyelftools
     pygments
