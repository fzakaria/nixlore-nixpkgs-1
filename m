From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pysolfc: use github as master source
Date: Sat, 13 Jul 2024 20:59:15 +0000
Message-ID: <326917.patch.7d9790a79f8a@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/7d9790a79f8a974025288e26775181f2a2a94fd4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caution: this commit does not build cleanly. A fixup comes next.
---
 pkgs/by-name/py/pysolfc/sources.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/sources.nix b/pkgs/by-name/py/pysolfc/sources.nix
index 0683385bbad6..2ea72b45b09c 100644
--- a/pkgs/by-name/py/pysolfc/sources.nix
+++ b/pkgs/by-name/py/pysolfc/sources.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchFromGitHub,
   fetchzip,
 }:
 
@@ -8,9 +9,11 @@
     self = {
       pname = "pysolfc";
       version = "2.21.0";
-      src = fetchzip {
-        url = "mirror://sourceforge/pysolfc/PySolFC-${self.version}.tar.xz";
-        hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
+      src = fetchFromGitHub {
+        owner = "shlomif";
+        repo = "PysolFC";
+        rev = "pysolfc-${self.version}";
+        hash = "sha256-2/a78Hbjn/okDyVs8f4rr7cS/nqwfcqDqdzvmggDv3g=";
       };
     };
   in
