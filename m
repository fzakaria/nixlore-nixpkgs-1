From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg: add patch for libxi dependencies
Date: Fri, 30 May 2025 11:51:49 +0000
Message-ID: <412319.patch.b0bb6e048e1a@nixpkgs.nixlore.dev>
In-Reply-To: <412319@nixpkgs.nixlore.dev>
References: <412319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412319/commits/b0bb6e048e1ab819e52161a75ddaad450eee22b6
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix            |  5 ++---
 pkgs/servers/x11/xorg/xi-public-requires.patch | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/x11/xorg/xi-public-requires.patch

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 7d1a21ad6026..c89dea1050a4 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -467,9 +467,8 @@ self: super:
       "man"
       "doc"
     ];
-    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
-      xorg.libXfixes
-      xorg.libXext
+    patches = [
+      ./xi-public-requires.patch
     ];
     configureFlags =
       lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
diff --git a/pkgs/servers/x11/xorg/xi-public-requires.patch b/pkgs/servers/x11/xorg/xi-public-requires.patch
new file mode 100644
index 000000000000..bcfac7e369dc
--- /dev/null
+++ b/pkgs/servers/x11/xorg/xi-public-requires.patch
@@ -0,0 +1,14 @@
+diff --git a/xi.pc.in b/xi.pc.in
+index d97db20..e152d92 100644
+--- a/xi.pc.in
++++ b/xi.pc.in
+@@ -6,7 +6,7 @@ includedir=@includedir@
+ Name: Xi
+ Description: X Input Extension Library
+ Version: @VERSION@
+-Requires: inputproto
+-Requires.private: x11 xext xfixes
++Requires: inputproto xext xfixes
++Requires.private: x11
+ Cflags: -I${includedir}
+ Libs: -L${libdir} -lXi
