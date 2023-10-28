From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cutter: update notice about python 3.11 compat
Date: Sat, 28 Oct 2023 11:55:35 +0000
Message-ID: <263951.patch.d0c6a4b79496@nixpkgs.nixlore.dev>
In-Reply-To: <263951@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951/commits/d0c6a4b79496a9235f0af57d9e0b38facaa26b93
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f10cb173e89d..f50cdfdd77fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19920,7 +19920,9 @@ with pkgs;
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
   cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix {
-    ## as of 2023-10-27: pyside2 is unsupported on python 3.11
+    ## as of 2023-11-06: cutter does not compile on python 3.11:
+    ##  include/shiboken2/pep384impl.h:337:3: error: #error Please check the buffer compatibility for this python version!
+    ##  https://github.com/NixOS/nixpkgs/pull/263951#discussion_r1382380743
     python = python310;
   };
 
