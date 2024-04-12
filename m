From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kdePackages.{kompare,libkomparediff2}: mark broken
Date: Fri, 12 Apr 2024 16:33:14 +0000
Message-ID: <303657.patch.1c224142f583@nixpkgs.nixlore.dev>
In-Reply-To: <303657@nixpkgs.nixlore.dev>
References: <303657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303657/commits/1c224142f583f1a53edeb283f6bd08c7b8e226f7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 still.
---
 pkgs/kde/gear/kompare/default.nix         | 5 ++++-
 pkgs/kde/gear/libkomparediff2/default.nix | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kompare/default.nix b/pkgs/kde/gear/kompare/default.nix
index 32bcaf2401d9..1607d88ad905 100644
--- a/pkgs/kde/gear/kompare/default.nix
+++ b/pkgs/kde/gear/kompare/default.nix
@@ -1,5 +1,8 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "kompare";
-  meta.mainProgram = "kompare";
+  meta = {
+    mainProgram = "kompare";
+    broken = true; # Qt5
+  };
 }
diff --git a/pkgs/kde/gear/libkomparediff2/default.nix b/pkgs/kde/gear/libkomparediff2/default.nix
index 43cccc19603f..eca12887d94b 100644
--- a/pkgs/kde/gear/libkomparediff2/default.nix
+++ b/pkgs/kde/gear/libkomparediff2/default.nix
@@ -6,4 +6,6 @@ mkKdeDerivation {
   pname = "libkomparediff2";
 
   extraBuildInputs = [qt5compat];
+
+  meta.broken = true; # Qt5
 }
