From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] st: move nixpkgs.config options inside the recipe
Date: Sat, 12 Jul 2025 16:26:55 +0000
Message-ID: <424634.patch.7e06a7c2d050@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/7e06a7c2d0504ab94b3611922d47bd64bb374672
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/st/default.nix | 7 ++++---
 pkgs/top-level/all-packages.nix                     | 6 +-----
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/st/default.nix b/pkgs/applications/terminal-emulators/st/default.nix
index 7657895061d7..23de36481dc5 100644
--- a/pkgs/applications/terminal-emulators/st/default.nix
+++ b/pkgs/applications/terminal-emulators/st/default.nix
@@ -9,9 +9,10 @@
   libXft,
   ncurses,
   writeText,
-  conf ? null,
-  patches ? [ ],
-  extraLibs ? [ ],
+  config,
+  conf ? config.st.conf or null,
+  patches ? config.st.patches or [ ],
+  extraLibs ? config.st.extraLibs or [ ],
   nixosTests,
   # update script dependencies
   gitUpdater,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 233f7dc24f4d..8044575c5462 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1567,11 +1567,7 @@ with pkgs;
     emojiSupport = true;
   };
 
-  st = callPackage ../applications/terminal-emulators/st {
-    conf = config.st.conf or null;
-    patches = config.st.patches or [ ];
-    extraLibs = config.st.extraLibs or [ ];
-  };
+  st = callPackage ../applications/terminal-emulators/st { };
   xst = callPackage ../applications/terminal-emulators/st/xst.nix { };
   mcaimi-st = callPackage ../applications/terminal-emulators/st/mcaimi-st.nix { };
 
