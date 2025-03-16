From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 07:48:18 +0000
Message-ID: <363609.c2727247392@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#issuecomment-2727247392
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the minimal required patch to get libfprint building again. The URU4000 driver has not been updated and as such, nss is still required for compilation.
```
diff --git a/libfprint/fp-device.h b/libfprint/fp-device.h
index 9dda747..6ab5934 100644
--- a/libfprint/fp-device.h
+++ b/libfprint/fp-device.h
@@ -113,6 +113,8 @@ typedef enum {
  * @FP_DEVICE_RETRY_REMOVE_FINGER: The scan did not succeed due to quality or
  *   pressure problems; the user should remove their finger from the scanner
  *   before retrying.
+ * @FP_DEVICE_RETRY_TOO_FAST: The scan did not succeed because the finger
+ *   swipe or touch was too fast.
  *
  * Error codes representing scan failures resulting in the user needing to
  * retry.
@@ -122,6 +124,7 @@ typedef enum {
   FP_DEVICE_RETRY_TOO_SHORT,
   FP_DEVICE_RETRY_CENTER_FINGER,
   FP_DEVICE_RETRY_REMOVE_FINGER,
+  FP_DEVICE_RETRY_TOO_FAST
 } FpDeviceRetry;
 
 /**
diff --git a/libfprint/fpi-device.c b/libfprint/fpi-device.c
index 1b9fa8f..5669e0f 100644
--- a/libfprint/fpi-device.c
+++ b/libfprint/fpi-device.c
@@ -116,6 +116,9 @@ fpi_device_retry_new (FpDeviceRetry error)
     case FP_DEVICE_RETRY_REMOVE_FINGER:
       msg = "Please try again after removing the finger first.";
       break;
+    case FP_DEVICE_RETRY_TOO_FAST:
+      msg = "The swipe was too fast, please try again.";
+      break;
 
     default:
       g_warning ("Unsupported error, returning general error instead!");
diff --git a/meson.build b/meson.build
index 674cd67..cdd2f0c 100644
--- a/meson.build
+++ b/meson.build
@@ -1,5 +1,5 @@
 project('libfprint', [ 'c', 'cpp' ],
-    version: '1.94.7',
+    version: '1.94.9',
     license: 'LGPLv2.1+',
     default_options: [
         'buildtype=debugoptimized',
```

This has been tested on personal hardware and full functionality appears to remain with the fingerprint store remaining intact.
