From: "TheTaoOfSu" <TheTaoOfSu@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk: add bootloadhid as a propagatedBuildInput to support flashing more hardware
Date: Fri, 23 May 2025 12:45:43 +0000
Message-ID: <410146.patch.f4e76817336c@nixpkgs.nixlore.dev>
In-Reply-To: <410146@nixpkgs.nixlore.dev>
References: <410146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410146/commits/f4e76817336c180a6d86b90f4e9601276e59839c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fb834fb3c13efa4ffb5dbada174f1da1b195653)
---
 pkgs/by-name/qm/qmk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index a249f661a993..987acd399487 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   pkgsCross,
   avrdude,
+  bootloadhid,
   dfu-programmer,
   dfu-util,
   wb32-dfu-updater,
@@ -42,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     ++ [
       # Binaries need to be in the path so this is in propagatedBuildInputs
       avrdude
+      bootloadhid
       dfu-programmer
       dfu-util
       wb32-dfu-updater
