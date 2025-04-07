From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gclient2nix: do not depend on nixpkgs path
Date: Mon, 07 Apr 2025 11:15:07 +0000
Message-ID: <396801.patch.6f9117d6048b@nixpkgs.nixlore.dev>
In-Reply-To: <396801@nixpkgs.nixlore.dev>
References: <396801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396801/commits/6f9117d6048b3dbe2c7d2a5eb11db6499287de68
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6e2cc9b6c02249e78845e9fa18b241f8c6667ec)
---
 pkgs/by-name/gc/gclient2nix/gclient2nix.py | 2 +-
 pkgs/by-name/gc/gclient2nix/package.nix    | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
index 8535593f0d18..62437086a849 100755
--- a/pkgs/by-name/gc/gclient2nix/gclient2nix.py
+++ b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
@@ -23,7 +23,7 @@ import gclient_utils
 logger = logging.getLogger(__name__)
 click_log.basic_config(logger)
 
-nixpkgs_path = "@nixpkgs_path@"
+nixpkgs_path = "<nixpkgs>"
 
 memory: Memory = Memory(user_cache_dir("gclient2nix"), verbose=0)
 
diff --git a/pkgs/by-name/gc/gclient2nix/package.nix b/pkgs/by-name/gc/gclient2nix/package.nix
index ee7251b9ffa7..7d55d0e234a8 100644
--- a/pkgs/by-name/gc/gclient2nix/package.nix
+++ b/pkgs/by-name/gc/gclient2nix/package.nix
@@ -3,7 +3,6 @@
   python3,
   runCommand,
   makeWrapper,
-  path,
   fetchgit,
   nurl,
   writers,
@@ -66,7 +65,6 @@ runCommand "gclient2nix"
     buildInputs = [ python ];
 
     # substitutions
-    nixpkgs_path = if builtins.pathExists (path + "/.git") then lib.cleanSource path else path;
     depot_tools_checkout = fetchgit {
       url = "https://chromium.googlesource.com/chromium/tools/depot_tools";
       rev = "452fe3be37f78fbecefa1b4b0d359531bcd70d0d";
