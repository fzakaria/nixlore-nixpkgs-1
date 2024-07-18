From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libfprint-2-tod1-vfs0090: fix build with newer dependencies
Date: Thu, 18 Jul 2024 10:23:56 +0000
Message-ID: <328139.patch.f89918a5b9ad@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139/commits/f89918a5b9ad2cf99c9f03ef7c79560f2037bf44
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ate-fpi_ssm_next_state_delayed-calls.patch | 34 +++++++++++++++++++
 .../libfprint-2-tod1-vfs0090/default.nix      |  9 ++---
 2 files changed, 39 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/libfprint-2-tod1-vfs0090/0003-Update-fpi_ssm_next_state_delayed-calls.patch

diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/0003-Update-fpi_ssm_next_state_delayed-calls.patch b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/0003-Update-fpi_ssm_next_state_delayed-calls.patch
new file mode 100644
index 000000000000..c4b22c3e3907
--- /dev/null
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/0003-Update-fpi_ssm_next_state_delayed-calls.patch
@@ -0,0 +1,34 @@
+From 5c65dd8e47fbb1d9ad0594a1334857e32c5de256 Mon Sep 17 00:00:00 2001
+From: Yurii Matsiuk <24990891+ymatsiuk@users.noreply.github.com>
+Date: Thu, 18 Jul 2024 13:40:38 +0200
+Subject: [PATCH] Update fpi_ssm_next_state_delayed calls
+
+---
+ vfs0090.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/vfs0090.c b/vfs0090.c
+index 8034faf..665c19d 100644
+--- a/vfs0090.c
++++ b/vfs0090.c
+@@ -1629,7 +1629,7 @@ led_blink_callback_with_ssm (FpiUsbTransfer *transfer, FpDevice *dev,
+ 
+   if (!error)
+     {
+-      fpi_ssm_next_state_delayed (ssm, 200, NULL);
++      fpi_ssm_next_state_delayed (ssm, 200);
+     }
+   else
+     {
+@@ -2951,7 +2951,7 @@ reactivate_ssm (FpiSsm *ssm, FpDevice *dev)
+   switch (fpi_ssm_get_cur_state (ssm))
+     {
+     case REACTIVATE_STATE_WAIT:
+-      fpi_ssm_next_state_delayed (ssm, 100, NULL);
++      fpi_ssm_next_state_delayed (ssm, 100);
+       break;
+ 
+     case REACTIVATE_STATE_DEACTIVATE:
+-- 
+2.45.1
+
diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
index e40fa4c3df76..4c6c89cdf078 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
@@ -1,14 +1,14 @@
 { stdenv, lib, fetchFromGitLab, pkg-config, libfprint, libfprint-tod, gusb, udev, nss, openssl, meson, pixman, ninja, glib }:
-stdenv.mkDerivation {
+stdenv.mkDerivation rec{
   pname = "libfprint-2-tod1-vfs0090";
-  version = "0.8.5";
+  version = "0.96.91";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "3v1n0";
     repo = "libfprint-tod-vfs0090";
-    rev = "6084a1545589beec0c741200b18b0902cca225ba";
-    sha256 = "sha256-tSML/8USd/LuHF/YGLvNgykixF6VYtfE4SXzeV47840=";
+    rev = "${version}";
+    sha256 = "sha256-Qy2GYyx5aG1HfeAMVsiI3wLbfaN0bfjAOG0Jd9OnCdU=";
   };
 
   patches = [
@@ -16,6 +16,7 @@ stdenv.mkDerivation {
     ./0001-vfs0090-add-missing-explicit-dependencies-in-meson.b.patch
     # TODO remove once https://gitlab.freedesktop.org/3v1n0/libfprint-tod-vfs0090/-/merge_requests/2 is merged
     ./0002-vfs0090-add-missing-linux-limits.h-include.patch
+    ./0003-Update-fpi_ssm_next_state_delayed-calls.patch
   ];
 
   nativeBuildInputs = [ pkg-config meson ninja ];
