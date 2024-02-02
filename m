From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] babeltrace2: init at 2.0.5
Date: Fri, 02 Feb 2024 01:30:50 +0000
Message-ID: <285681.patch.7e1dccce864f@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/7e1dccce864f5bdad4d692fc50db4b11ce88c0b6
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate from babeltrace 1.x as "the Babeltrace 2 project is completely
independent from Babeltrace 1".

https://github.com/efficios/babeltrace/releases/tag/v2.0.0
---
 pkgs/development/tools/misc/babeltrace/v2.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/misc/babeltrace/v2.nix

diff --git a/pkgs/development/tools/misc/babeltrace/v2.nix b/pkgs/development/tools/misc/babeltrace/v2.nix
new file mode 100644
index 000000000000..a804ec0ae9a8
--- /dev/null
+++ b/pkgs/development/tools/misc/babeltrace/v2.nix
@@ -0,0 +1,15 @@
+{ callPackage
+}:
+
+callPackage ./common.nix
+{
+  version = "2.0.5";
+  hash = "sha256-8jY+zOI1Xqht9ybVDPelJgKrGTheIuzGaiaGV3dGJ+4=";
+}
+{
+  pname = "babeltrace2";
+
+  preBuild = ''
+    makeFlagsArray+=(CFLAGS="-Wno-error=stringop-truncation -Wno-error=null-dereference")
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fec8a8c3fa56..333d97168092 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18449,6 +18449,8 @@ with pkgs;
 
   babeltrace = callPackage ../development/tools/misc/babeltrace/v1.nix { };
 
+  babeltrace2 = callPackage ../development/tools/misc/babeltrace/v2.nix { };
+
   bam = callPackage ../development/tools/build-managers/bam { };
 
   bandit = with python3Packages; toPythonApplication bandit;
