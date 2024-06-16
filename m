From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ustreamer: add janus-gateway webrtc support
Date: Sun, 16 Jun 2024 00:09:31 +0000
Message-ID: <319901.rc1641582265@nixpkgs.nixlore.dev>
In-Reply-To: <319901.rc1641166542@nixpkgs.nixlore.dev>
References: <319901@nixpkgs.nixlore.dev> <319901.rc1641166542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319901#discussion_r1641582265
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
> @@ -1,5 +1,26 @@
> [...]
> +, alsa-lib
> +, speex
> +, jansson
> +, libopus
> +, withJanus ? true
> +}:
> +let
> +  patchedJanus = runCommand "janus-gateway-ustreamer-patched" {} ''

```diff
diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
index 64c28cdf3ded..b612584d8b0f 100644
--- a/pkgs/applications/video/ustreamer/default.nix
+++ b/pkgs/applications/video/ustreamer/default.nix
@@ -7,7 +7,6 @@
 , libdrm
 , pkg-config
 , janus-gateway
-, runCommand
 , glib
 , alsa-lib
 , speex
@@ -15,12 +14,6 @@
 , libopus
 , withJanus ? true
 }:
-let
-  patchedJanus = runCommand "janus-gateway-ustreamer-patched" {} ''
-    cp -r --no-preserve=mode ${janus-gateway.dev} $out
-    substituteInPlace $out/include/janus/plugins/plugin.h --replace 'refcount.h' '../refcount.h'
-  '';
-in
 stdenv.mkDerivation rec {
   pname = "ustreamer";
   version = "6.12";
@@ -38,7 +31,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libdrm
   ] ++ lib.optionals withJanus [
-    patchedJanus
+    janus-gateway
     glib
     alsa-lib
     jansson
@@ -53,6 +46,9 @@ stdenv.mkDerivation rec {
     "WITH_V4P=1"
   ] ++ lib.optionals withJanus [
     "WITH_JANUS=1"
+    # Workaround issues with Janus C Headers
+    # https://github.com/pikvm/ustreamer/blob/793f24c4/docs/h264.md#fixing-janus-c-headers
+    "CFLAGS=-I${lib.getDev janus-gateway}/include/janus"
   ];
 
   enableParallelBuilding = true;
```
