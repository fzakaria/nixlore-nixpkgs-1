From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:47 +0000
Message-ID: <387549.patch.b2c808ec7bf9@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/b2c808ec7bf9c54f48d82f814dbb5279176fd4f7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/isobiscuit/default.nix | 1 -
 pkgs/top-level/all-packages.nix                  | 4 +++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index 6341bef90e8e..c797bf63002e 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
     pyyaml
     colorama
     poetry-core
-
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6b9b01139a4..80b04919e81c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,7 +964,9 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../tools/virtualization/isobiscuit { };
+  isobiscuit = callPackage ../tools/virtualization/isobiscuit {
+    buildPythonPackage = python3Packages.buildPythonPackage;
+  };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
