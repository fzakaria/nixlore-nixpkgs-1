From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Wed, 22 Jan 2025 10:41:24 +0000
Message-ID: <375029.c2606883917@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2606883917
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I have been rebasing, here is a diff with the changes Vika proposed:

```diff
diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index fdc902b3a39a..11db576b6e87 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -25,8 +25,8 @@
   gjs,
   libintl,
   dbus,
-  withTpm2Tss ? lib.meta.availableOn stdenv.hostPlatform tpm2-tss && stdenv.hostPlatform.isx86_64,
-  abrmdSupport ? withTpm2Tss,
+  withTpm2Tss ? false,
+  abrmdSupport ? false,
   tpm2-tss,
   swtpm,
   tpm2-abrmd,
@@ -213,6 +213,11 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/GNOME/libsecret";
     license = lib.licenses.lgpl21Plus;
     mainProgram = "secret-tool";
-    inherit (glib.meta) platforms maintainers;
+    platforms =
+      if withTpm2Tss then
+        lib.intersectLists glib.meta.platforms tpm2-tss.meta.platforms
+      else
+        glib.meta.platforms;
+    inherit (glib.meta) maintainers;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d88e3d92b89d..0c75faabf270 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9758,6 +9758,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices Foundation;
   };
 
+  libsecret-tpm = libsecret.override { withTpm2Tss = true; };
+
   libsigcxx = callPackage ../development/libraries/libsigcxx { };
 
   libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
```
