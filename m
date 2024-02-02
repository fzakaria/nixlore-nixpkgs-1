From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.babeltrace, python3Packages.babeltrace2: group under babeltracePackages
Date: Fri, 02 Feb 2024 01:30:54 +0000
Message-ID: <285681.patch.c90fddf26102@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/c90fddf261022ad287a11b6d22e25b21757351c7
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/babeltrace/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                    | 6 ++++--
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/misc/babeltrace/default.nix

diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
new file mode 100644
index 000000000000..0919d1705abe
--- /dev/null
+++ b/pkgs/development/tools/misc/babeltrace/default.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+{
+  v1 = callPackage ./v1.nix { };
+  v2 = callPackage ./v2.nix { };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 333d97168092..859076fbb619 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18447,9 +18447,11 @@ with pkgs;
 
   b4 = callPackage ../development/tools/b4 { };
 
-  babeltrace = callPackage ../development/tools/misc/babeltrace/v1.nix { };
+  babeltracePackages = callPackage ../development/tools/misc/babeltrace { };
 
-  babeltrace2 = callPackage ../development/tools/misc/babeltrace/v2.nix { };
+  babeltrace = babeltracePackages.v1;
+
+  babeltrace2 = babeltracePackages.v2;
 
   bam = callPackage ../development/tools/build-managers/bam { };
 
