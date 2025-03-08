From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Sat, 08 Mar 2025 18:09:17 +0000
Message-ID: <388259.patch.c3ef72b194a2@nixpkgs.nixlore.dev>
In-Reply-To: <388259@nixpkgs.nixlore.dev>
References: <388259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388259/commits/c3ef72b194a246b23893323cfff30363cec099e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2ff61057314..718d03b4ba8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,8 +964,9 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-
-  isobiscuit = callPackage ../by-name/is/isobiscuit/package.nix { };
+  isobiscuit = callPackage ../tools/virtualization/isobiscuit {
+    buildPythonPackage = python3Packages.buildPythonPackage;
+  };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
