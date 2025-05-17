From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapWatcom: Fix file identification checks
Date: Sat, 17 May 2025 23:04:27 +0000
Message-ID: <408188.patch.539dedccd1eb@nixpkgs.nixlore.dev>
In-Reply-To: <408188@nixpkgs.nixlore.dev>
References: <408188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408188/commits/539dedccd1eb352cb918204261b7d68d66ffeb49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0de0388b3e179df0d7d7562e595b52303c0bd809)
---
 .../development/compilers/open-watcom/wrapper.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/wrapper.nix b/pkgs/development/compilers/open-watcom/wrapper.nix
index 878253f2caf3..fe29ac1af820 100644
--- a/pkgs/development/compilers/open-watcom/wrapper.nix
+++ b/pkgs/development/compilers/open-watcom/wrapper.nix
@@ -150,11 +150,16 @@ let
                   wcl -bcl=dos -fe=dos test.c
 
                   echo "Test file format"
-                  file ./linux | grep "32-bit" | grep "Linux"
-                  file ./nt.exe | grep "PE32" | grep "Windows"
-                  file ./dos4g.exe | grep "MS-DOS" | grep "LE executable"
-                  file ./windows.exe | grep "MS-DOS" | grep "Windows 3.x"
-                  file ./dos.exe | grep "MS-DOS" | grep -v "LE" | grep -v "Windows 3.x"
+                  file ./linux
+                  file ./linux | grep "32-bit" | grep -q "Linux"
+                  file ./nt.exe
+                  file ./nt.exe | grep "PE32" | grep -q "Windows"
+                  file ./dos4g.exe
+                  file ./dos4g.exe | grep "MS-DOS" | grep -q "executable, LE"
+                  file ./windows.exe
+                  file ./windows.exe | grep "MS-DOS" | grep -q "Windows 3.00"
+                  file ./dos.exe
+                  file ./dos.exe | grep "MS-DOS" | grep -v "LE" | grep -qv "Windows 3."
                   touch $out
                 '';
           };
