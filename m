From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.3.0-unstable-2024-10-14 -> 0.4.0
Date: Fri, 01 Nov 2024 02:42:32 +0000
Message-ID: <352770.patch.67ba2ae7457d@nixpkgs.nixlore.dev>
In-Reply-To: <352770@nixpkgs.nixlore.dev>
References: <352770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352770/commits/67ba2ae7457d86f2af909088936b9ee40123aaf5
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sh/shadps4/av_err2str_macro.patch | 28 +++++++++++++++++++
 pkgs/by-name/sh/shadps4/package.nix           | 14 ++++++----
 2 files changed, 37 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/sh/shadps4/av_err2str_macro.patch

diff --git a/pkgs/by-name/sh/shadps4/av_err2str_macro.patch b/pkgs/by-name/sh/shadps4/av_err2str_macro.patch
new file mode 100644
index 000000000000..cb4507b6a35c
--- /dev/null
+++ b/pkgs/by-name/sh/shadps4/av_err2str_macro.patch
@@ -0,0 +1,28 @@
+diff --git a/src/core/libraries/videodec/videodec2_impl.cpp b/src/core/libraries/videodec/videodec2_impl.cpp
+index 021965e..31eb537 100644
+--- a/src/core/libraries/videodec/videodec2_impl.cpp
++++ b/src/core/libraries/videodec/videodec2_impl.cpp
+@@ -8,6 +8,16 @@
+ #include "common/logging/log.h"
+ #include "core/libraries/error_codes.h"
+ 
++#ifdef av_err2str 
++#undef av_err2str 
++#include <string> 
++av_always_inline std::string av_err2string(int errnum) { 
++    char errbuf[AV_ERROR_MAX_STRING_SIZE]; 
++    return av_make_error_string(errbuf, AV_ERROR_MAX_STRING_SIZE, errnum); 
++} 
++#define av_err2str(err) av_err2string(err).c_str() 
++#endif // av_err2str
++
+ namespace Libraries::Vdec2 {
+ 
+ std::vector<OrbisVideodec2AvcPictureInfo> gPictureInfos;
+@@ -225,4 +235,4 @@ AVFrame* VdecDecoder::ConvertNV12Frame(AVFrame& frame) {
+     return nv12_frame;
+ }
+ 
+-} // namespace Libraries::Vdec2
+\ No newline at end of file
++} // namespace Libraries::Vdec2
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 9c751d267334..5484724d886e 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -33,15 +33,15 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.3.0-unstable-2024-10-14";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "09725bd921088b73746605e672abf6ff40171880";
-    hash = "sha256-NtIiqmiZ1iCciMjT1cL7ONWxNHRO/0bci/thLrcORjo=";
+    rev = "refs/tags/v.${finalAttrs.version}";
+    hash = "sha256-dAhm9XMFnpNmbgi/TGktNHMdFDYPOWj31pZkBoUfQhA=";
     fetchSubmodules = true;
   };
 
@@ -55,6 +55,9 @@ stdenv.mkDerivation {
     # downloading an AppImage and trying to run it just won't work.
     # https://github.com/shadps4-emu/shadPS4/issues/1368
     ./0001-Disable-update-checking.patch
+
+    # https://github.com/shadps4-emu/shadPS4/issues/1457
+    ./av_err2str_macro.patch
   ];
 
   buildInputs = [
@@ -132,9 +135,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Early in development PS4 emulator";
     homepage = "https://github.com/shadps4-emu/shadPS4";
+    changelog = "https://github.com/shadps4-emu/shadPS4/releases/tag/v.${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ ryand56 ];
     mainProgram = "shadps4";
     platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;
   };
-}
+})
