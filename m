From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imake: Fix missing preInstall code
Date: Wed, 18 Jun 2025 12:08:35 +0000
Message-ID: <417819.patch.7484b304b534@nixpkgs.nixlore.dev>
In-Reply-To: <417819@nixpkgs.nixlore.dev>
References: <417819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417819/commits/7484b304b534abe3adf3580a18051f0427cb210a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder.sh would previously source a specified x11BuildHook. Now that imake was pulled out from the big xorg code, there's nothing to actually handle a set x11BuildHook.

In imake's case, this hook added code to preInstall to symlink some config and template files from xorg-cf-files. This was causing x11_ssh_askpass to FTBFS.

Drop the separate file & x11BuildHook attribute, and put its code into the package file proper.
---
 pkgs/by-name/im/imake/package.nix       | 6 +++++-
 pkgs/by-name/im/imake/x11-build-hook.sh | 6 ------
 2 files changed, 5 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/by-name/im/imake/x11-build-hook.sh

diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
index a04cbadc8527..7cb1ec18db4c 100644
--- a/pkgs/by-name/im/imake/package.nix
+++ b/pkgs/by-name/im/imake/package.nix
@@ -55,9 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
     }\"'";
   };
 
+  preInstall = ''
+    mkdir -p $out/lib/X11/config
+    ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config
+  '';
+
   inherit tradcpp xorg-cf-files;
   setupHook = ./setup-hook.sh;
-  x11BuildHook = ./x11-build-hook.sh;
 
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
diff --git a/pkgs/by-name/im/imake/x11-build-hook.sh b/pkgs/by-name/im/imake/x11-build-hook.sh
deleted file mode 100644
index 4ab5e2ae160b..000000000000
--- a/pkgs/by-name/im/imake/x11-build-hook.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-preInstall() {
-    mkdir -p $out/lib/X11/config
-    ln -s $xorgcffiles/lib/X11/config/* $out/lib/X11/config
-    #touch $out/lib/X11/config/host.def # !!! hack
-    #touch $out/lib/X11/config/date.def # !!! hack
-}
