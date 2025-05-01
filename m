From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amule: packages adopted by @aciceri and add `mainProgram`
Date: Thu, 01 May 2025 13:26:06 +0000
Message-ID: <403310.patch.737a82bb3ee3@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310/commits/737a82bb3ee3b1d0249038fd9c2851fc42f0ccc9
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amule/package.nix | 5 +++--
 pkgs/top-level/all-packages.nix   | 3 +++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index 791f01e1c906..87225a32e87b 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -3,6 +3,7 @@
   enableDaemon ? false, # build amule daemon
   httpServer ? false, # build web interface for the daemon
   client ? false, # build amule remote gui
+  mainProgram ? "amule",
   fetchFromGitHub,
   fetchpatch,
   stdenv,
@@ -103,10 +104,10 @@ stdenv.mkDerivation rec {
       no adware or spyware as is often found in proprietary P2P
       applications.
     '';
-
     homepage = "https://github.com/amule-project/amule";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ aciceri ];
+    inherit mainProgram;
     platforms = lib.platforms.unix;
     # Undefined symbols for architecture arm64: "_FSFindFolder"
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bcb0283f88f..2aa00bf5f19c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1531,16 +1531,19 @@ with pkgs;
   amule-daemon = amule.override {
     monolithic = false;
     enableDaemon = true;
+    mainProgram = "amuled";
   };
 
   amule-gui = amule.override {
     monolithic = false;
     client = true;
+    mainProgram = "amulegui";
   };
 
   amule-web = amule.override {
     monolithic = false;
     httpServer = true;
+    mainProgram = "amuleweb";
   };
 
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
