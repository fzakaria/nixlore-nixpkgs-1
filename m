From: =?utf-8?q?Jo=C3=A9_Dupuis?= <joe@dupuis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update REXML to fix a dependency resolution issue.
Date: Fri, 14 Jun 2024 23:39:48 +0000
Message-ID: <319934.patch.661debb31e7e@nixpkgs.nixlore.dev>
In-Reply-To: <319934@nixpkgs.nixlore.dev>
References: <319934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319934/commits/661debb31e7e35f4b9de63621bd68bc8e2fa24f2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

REXML accidentally added a version pin on a default gem (strscan)
without bumping the major version.

REXML removed the pin on strscan in 3.3.0
https://github.com/ruby/rexml/commit/f1df7d13b3e57a5e059273d2f0870163c08d7420#diff-75d0a867bbfd5e375164c17cf7a9df96761fb050e7308f3918ad6fe1fe12d27dL58

(cherry picked from commit 5ba6bb7ad9710e6aeb9a2b23d45d24ed5055d59a)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 18819de3029c..62d65ff03b8d 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3127,10 +3127,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "sha256-CQioY4HZ+XOCRoDfTgp1QidmJy8DscDknbfnnCPbETU=";
+      sha256 = "0428ady49qssmnmwnafzrjvyba8mzbridsgblv7c7kmd0vqgfn99";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.3.0";
   };
   rmagick = {
     dependencies = ["observer" "pkg-config"];
