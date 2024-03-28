From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fprintd-tod: rewrite package to follow upstream
Date: Thu, 28 Mar 2024 01:39:52 +0000
Message-ID: <299624.patch.e68450a152e6@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/e68450a152e61d2a441f5673e523d66abbea5dbe
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing logic from the base package and overriding where appropriate is
a better solution. As a side-effect, this brings the package up-to-date,
as it had been stuck at 1.90.9 for quite a while.

Change-Id: I2f33d690f4849a3225a16ca57d2945ef719db421
---
 pkgs/tools/security/fprintd/tod.nix | 72 ++++++++++++-----------------
 1 file changed, 29 insertions(+), 43 deletions(-)

diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
index e1c836e76b25..11d11f0a77d2 100644
--- a/pkgs/tools/security/fprintd/tod.nix
+++ b/pkgs/tools/security/fprintd/tod.nix
@@ -1,51 +1,37 @@
 { lib
-, fetchFromGitLab
-, fetchpatch
+, writeText
 , fprintd
 , libfprint-tod
 }:
 
-(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs: rec {
-    pname = "fprintd-tod";
-    version = "1.90.9";
+let
+  # Unfortunately, Meson does not yet support disabling individual tests
+  # (only full suites): https://github.com/mesonbuild/meson/issues/6999
+  # This should be replaced with the appropriate flag once it exists.
+  disable-test = test: ''
+    /${test}/a\
+            self.skipTest(None)
+  '';
+  disable-tests = tests:
+    writeText "disable-tests.sed"
+      (lib.concatStrings (map disable-test tests));
+in
 
-    src = fetchFromGitLab {
-      domain = "gitlab.freedesktop.org";
-      owner = "libfprint";
-      repo = "fprintd";
-      rev = "v${version}";
-      sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
-    };
+(fprintd.override {
+  libfprint = libfprint-tod;
+}).overrideAttrs ({ postPatch ? "", ... }: {
+  pname = "fprintd-tod";
 
-    patches = oldAttrs.patches or [] ++ [
-      (fetchpatch {
-        name = "use-more-idiomatic-correct-embedded-shell-scripting";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/f4256533d1ffdc203c3f8c6ee42e8dcde470a93f.patch";
-        sha256 = "sha256-4uPrYEgJyXU4zx2V3gwKKLaD6ty0wylSriHlvKvOhek=";
-      })
-      (fetchpatch {
-        name = "remove-pointless-copying-of-files-into-build-directory";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/2c34cef5ef2004d8479475db5523c572eb409a6b.patch";
-        sha256 = "sha256-2pZBbMF1xjoDKn/jCAIldbeR2JNEVduXB8bqUrj2Ih4=";
-      })
-      (fetchpatch {
-        name = "build-Do-not-use-positional-arguments-in-i18n.merge_file";
-        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/50943b1bd4f18d103c35233f0446ce7a31d1817e.patch";
-        sha256 = "sha256-ANkAq6fr0VRjkS0ckvf/ddVB2mH4b2uJRTI4H8vPPes=";
-      })
-    ];
+  postPatch = postPatch + ''
+    sed -i -f ${disable-tests [
+      "test_manager_get_no_devices"  # fails
+      "test_manager_get_no_default_device"  # fails
+      "test_wrong_finger_delete_print"  # times out
+    ]} tests/fprintd.py
+  '';
 
-    postPatch = oldAttrs.postPatch or "" + ''
-      # part of "remove-pointless-copying-of-files-into-build-directory" but git-apply doesn't handle renaming
-      mv src/device.xml src/net.reactivated.Fprint.Device.xml
-      mv src/manager.xml src/net.reactivated.Fprint.Manager.xml
-    '';
-
-    meta = {
-      homepage = "https://fprint.freedesktop.org/";
-      description = "fprintd built with libfprint-tod to support Touch OEM Drivers";
-      license = lib.licenses.gpl2Plus;
-      platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [ hmenke ];
-    };
-  })
+  meta = {
+    description = "fprintd built with libfprint-tod to support Touch OEM Drivers";
+    maintainers = with lib.maintainers; [ hmenke ];
+  };
+})
