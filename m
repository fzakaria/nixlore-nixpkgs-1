From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: Add nixSupport.cc-cflags-link
Date: Fri, 15 Nov 2024 14:51:55 +0000
Message-ID: <356189.patch.16835bf1bfe3@nixpkgs.nixlore.dev>
In-Reply-To: <356189@nixpkgs.nixlore.dev>
References: <356189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356189/commits/16835bf1bfe3c3577ea5e62a1493eba6b7ce39fc
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this patch, I could not find a way to do `stdenv.cc.override {
nixSupport.* = ...; }` that would enable passing flags to the linker
driver.

There is `nixSupport.cc-ldflags`, but those flags go directly to the
linker via NIX_LDFLAGS which uses `-Wl,$flag`, and some flags need to be
sent to the driver via NIX_CFLAGS_LINK.

There are some flags which want to only be passed to the linker,
otherwise they emit compiler driver warnings about unused arguments,
which can be noisy.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/build-support/cc-wrapper/add-flags.sh     | 4 ++++
 pkgs/build-support/cc-wrapper/add-hardening.sh | 2 +-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh    | 1 +
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 2c3dc8884023..d6605ebb0be7 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -50,6 +50,10 @@ if [ -e @out@/nix-support/cc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
+if [ -e @out@/nix-support/cc-cflags-link ]; then
+    NIX_CFLAGS_LINK_@suffixSalt@="$(< @out@/nix-support/cc-cflags-link) $NIX_CFLAGS_LINK_@suffixSalt@"
+fi
+
 if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 4440d99ccaba..ab9da350e35e 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -97,7 +97,7 @@ for flag in "${!hardeningEnableMap[@]}"; do
       hardeningCFlagsBefore=('-fPIE' "${hardeningCFlagsBefore[@]}")
       if [[ ! (" ${params[*]} " =~ " -shared " || " ${params[*]} " =~ " -static ") ]]; then
         if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie >&2; fi
-        hardeningCFlagsBefore=('-pie' "${hardeningCFlagsBefore[@]}")
+        hardeningCFlagsLinkBefore=('-pie' "${hardeningCFlagsLinkBefore[@]}")
       fi
       ;;
     pic)
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index da1a709684da..9c8dde9e7ee8 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -183,6 +183,7 @@ extraBefore=(${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLA
 if [ "$dontLink" != 1 ]; then
     linkType=$(checkLinkType $NIX_LDFLAGS_BEFORE_@suffixSalt@ "${params[@]}" ${NIX_CFLAGS_LINK_@suffixSalt@:-} $NIX_LDFLAGS_@suffixSalt@)
 
+    extraBefore+=(${hardeningCFlagsLinkBefore[@]+"${hardeningCFlagsLinkBefore[@]}"})
     # Add the flags that should only be passed to the compiler when
     # linking.
     extraAfter+=($(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_@suffixSalt@))
