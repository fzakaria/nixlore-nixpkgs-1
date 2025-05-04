From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: work around gcc -B bug
Date: Sun, 04 May 2025 21:23:57 +0000
Message-ID: <404217.patch.4b5eadc2352c@nixpkgs.nixlore.dev>
In-Reply-To: <404217@nixpkgs.nixlore.dev>
References: <404217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404217/commits/4b5eadc2352c1a19b2e38be19b565f01246968c6
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems #395000 fixed things for clang
but broke them for gcc. turns out gcc
specifically wants the older value,
while clang specifically wants the newer one.

this is because of an apparent [bug][1]
in how it handles -B options.

so, this PR reverts #395000 for gcc.
it also places an assert in case the user
ever supplies bintools that we can't
tell gcc to use (because their targetPrefix
isn't one of the 2 prefixes that gcc tries).

[1]: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849366972
---
 pkgs/build-support/cc-wrapper/default.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index f12fe4d18bec..2fb0effca1df 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -152,6 +152,25 @@ let
   # Analogously to cc_solib and gccForLibs_solib
   libcxx_solib = "${getLib libcxx}/lib";
 
+  # The path suffix used to construct the -B <bintools>/bin/<suffix>
+  # option, which forces the compiler to use the supplied bintools
+  # (unless overriden at runtime) for assembly, stripping, linking...
+  bintools_targetPrefix =
+    if isGNU then
+      # gcc has a bug that causes -B options with suffixes to be ignored
+      # for tool invocations done by collect2 rather than gcc directly.
+      # thankfully, it also has the quirk of searching each entry twice,
+      # as-is and appending the compiler's target prefix. so, as long as
+      # bintool's suffix matches the compiler's target, we can supply a
+      # suffix-less -B option:
+      assert lib.elem bintools.targetPrefix [
+        ""
+        "${targetPlatform.config}-"
+      ];
+      ""
+    else
+      bintools.targetPrefix;
+
   # The following two functions, `isGccArchSupported` and
   # `isGccTuneSupported`, only handle those situations where a flag
   # (`-march` or `-mtune`) is accepted by one compiler but rejected
@@ -879,8 +898,8 @@ stdenvNoCC.mkDerivation {
       # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
       cc = optionalString (!nativeTools) cc;
       wrapperName = "CC_WRAPPER";
-      inherit suffixSalt coreutils_bin bintools;
-      bintools_targetPrefix = bintools.targetPrefix;
+      inherit suffixSalt coreutils_bin;
+      inherit bintools bintools_targetPrefix;
       inherit libc_bin libc_dev libc_lib;
       inherit darwinPlatformForCC;
       default_hardening_flags_str = builtins.toString defaultHardeningFlags;
