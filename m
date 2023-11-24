From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qutebrowser: use spliced qt6Packages
Date: Fri, 24 Nov 2023 12:30:58 +0000
Message-ID: <269626.patch.6d0eb53cd116@nixpkgs.nixlore.dev>
In-Reply-To: <269626@nixpkgs.nixlore.dev>
References: <269626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269626/commits/6d0eb53cd116bdc920d4d109fc5c2e8222efc3dc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bd758c9634eef2d58822b4aaa424051f613da0d)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc3ee1f3b225..dead41100f6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35028,7 +35028,7 @@ with pkgs;
   };
 
   qutebrowser = callPackage ../applications/networking/browsers/qutebrowser {
-    inherit (qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
+    inherit (__splicedPackages.qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
   };
 
   qutebrowser-qt5 = callPackage ../applications/networking/browsers/qutebrowser {
