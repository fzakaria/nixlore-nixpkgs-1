From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modules/noXLibs: rework description to better reflect what the module does
Date: Fri, 13 Sep 2024 22:35:23 +0000
Message-ID: <341682.patch.fd9e73c64778@nixpkgs.nixlore.dev>
In-Reply-To: <341682@nixpkgs.nixlore.dev>
References: <341682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341682/commits/fd9e73c6477800ce800835de807678bb34eb80a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index e3fd0b34ddf4..31838bdf8384 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -1,17 +1,21 @@
-# This module gets rid of all dependencies on X11 client libraries
-# (including fontconfig).
 { config, lib, ... }:
+
 {
   options = {
     environment.noXlibs = lib.mkOption {
       type = lib.types.bool;
       default = false;
       description = ''
-        Switch off the options in the default configuration that
-        require X11 libraries. This includes client-side font
-        configuration and SSH forwarding of X11 authentication
-        in. Thus, you probably do not want to enable this option if
-        you want to run X11 programs on this machine via SSH.
+        This is an advanced options that switches off options in the default configuration that require GUI libraries
+        and adds overlays to remove such dependencies in some packages.
+        This includes client-side font configuration and SSH forwarding of X11 authentication.
+        Thus, you do *not* want to enable this option on a graphical system or if you want to run X11 programs via SSH.
+
+        ::: {.warning}
+        The added overlays cause package rebuilds due to cache misses.
+        Also some packages might fail to build due to the added overlays.
+        When enabling this option you should be able to recognize such build failures and act accordingly on them.
+        :::
       '';
     };
   };
