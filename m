From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] ld64: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:48 +0000
Message-ID: <352129.patch.e38106815e4e@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/e38106815e4e8177b196ddffe2f6dc639c446ea4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make `-DPRIVATE` unconditional, as it’s required for a
XNU header definition that is only used on `x86_64-darwin`, but was
coincidentally getting set by a now‐obsolete compatibility shim.
---
 pkgs/by-name/ld/ld64/meson.build | 47 ++++----------------------------
 1 file changed, 5 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
index 84468e6f9938..c9068b75d026 100644
--- a/pkgs/by-name/ld/ld64/meson.build
+++ b/pkgs/by-name/ld/ld64/meson.build
@@ -25,48 +25,6 @@ openssl = dependency('openssl', version : '>=3.0')
 xar = cc.find_library('xar')
 
 
-# Feature tests
-
-# macOS 10.12 does not support `DISPATCH_APPLY_AUTO`. Fortunately, `DISPATCH_APPLY_CURRENT_ROOT_QUEUE` has the
-# same value and was repurposed in subsequent releases as `DISPATCH_APPLY_AUTO`.
-dispatch_apply_auto_test = '''
-#include <dispatch/dispatch.h>
-int main(int argc, char* argv[]) {
-    dispatch_queue_t queue = DISPATCH_APPLY_AUTO;
-    return 0;
-}
-'''
-if not cc.compiles(
-    dispatch_apply_auto_test,
-    args : '-Wno-unused-command-line-argument',
-    name : 'supports DISPATCH_APPLY_AUTO',
-)
-    add_project_arguments(
-        '-include', 'dispatch/private.h',
-        '-DDISPATCH_APPLY_AUTO=DISPATCH_APPLY_CURRENT_ROOT_QUEUE',
-        '-DPRIVATE', # The required API is private on the 10.12 SDK.
-        language: ['c', 'cpp'],
-    )
-endif
-
-# The return type of `dispatch_get_global_queue` was changed in 10.14.
-# Use the older type if the SDK does not support it.
-dispatch_queue_global_test = '''
-#include <dispatch/dispatch.h>
-int main(int argc, char* argv[]) {
-    dispatch_queue_global_t queue = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);
-    return 0;
-}
-'''
-if not cc.compiles(
-    dispatch_queue_global_test,
-    args : '-Wno-unused-command-line-argument',
-    name : 'supports dispatch_queue_global_t',
-)
-    add_project_arguments('-Ddispatch_queue_global_t=dispatch_queue_t', language : ['c', 'cpp'])
-endif
-
-
 # Generated files
 
 compile_stubs_h = custom_target(
@@ -143,6 +101,11 @@ ld64 = executable(
     dependencies : [libtapi, openssl, xar],
     include_directories : incdirs,
     install : true,
+    cpp_args : [
+        # Required for `_COMM_PAGE_CPU_CAPABILITIES64` in
+        # <System/machine/cpu_capabilities.h> on `x86_64-darwin`
+        '-DPRIVATE',
+    ],
     # These linker flags mirror those used in a release build of the Xcode project.
     # See: https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/ld64.xcodeproj/project.pbxproj#L1292-L1299.
     link_args : [
