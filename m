From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix building with clang on linux
Date: Thu, 26 Feb 2026 16:21:58 +0000
Message-ID: <359857.c3967678189@nixpkgs.nixlore.dev>
In-Reply-To: <359857@nixpkgs.nixlore.dev>
References: <359857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359857#issuecomment-3967678189
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling functions from IFUNC resolvers comes with some limitations.

We can find some details in [section 9.4.1 GNU C Library IFUNC interface](https://github.com/ARM-software/abi-aa/blob/main/sysvabi64/sysvabi64.rst#941gnu-c-library-ifunc-interface) of the Aarch64 System V ABI documentation.

- "The following recommendations for writing IFUNC resolvers apply to the GNU glibc dynamic loader."
- "In position-independent code an IFUNC resolver functions must not call a function that requires a PLT entry."

I believe the quotes above are relevant to this issue described in my earlier comment.

The documentation also describes that on aarch64 `HWCAP` settings are passed via arguments to IFUNC resolvers.
So a proper fix would probably be to just use those instead of trying to get them via `getauxval`.

~~Disclaimer: I have not yet verified this. Currently this is only based on what I think the docs say.~~
UPDATE: I patched it to use hwcap from its arguments and that seems to work.

hacky-patch.diff
```diff
diff --git a/src/dispatcher.c b/src/dispatcher.c
index a817e74..ac92203 100644
--- a/src/dispatcher.c
+++ b/src/dispatcher.c
@@ -98,14 +98,14 @@
     }                                                                          \
                                                                                \
     /* resolver */                                                             \
-    static RTYPE (*JOIN(resolve_, NAME)(void))(__VA_ARGS__) {                  \
-        if (check_sve2()) {                                                    \
+    static RTYPE (*JOIN(resolve_, NAME)(uint64_t a, uint64_t *b))(__VA_ARGS__) { \
+        if (check_sve2(a, b)) {                                                \
             return JOIN(sve2_, NAME);                                          \
         }                                                                      \
-        if (check_sve()) {                                                     \
+        if (check_sve(a, b)) {                                                 \
             return JOIN(sve_, NAME);                                           \
         }                                                                      \
-        if (check_neon()) {                                                    \
+        if (check_neon(a, b)) {                                                \
             return JOIN(neon_, NAME);                                          \
         }                                                                      \
         /* anything else is fail */                                            \
diff --git a/src/hs_valid_platform.c b/src/hs_valid_platform.c
index 0af36b6..557b0e5 100644
--- a/src/hs_valid_platform.c
+++ b/src/hs_valid_platform.c
@@ -45,11 +45,7 @@ hs_error_t HS_CDECL hs_valid_platform(void) {
         return HS_ARCH_ERROR;
     }
 #elif defined(ARCH_ARM32) || defined(ARCH_AARCH64)
-   if (check_neon()) {
-        return HS_SUCCESS;
-    } else {
-        return HS_ARCH_ERROR;
-    }
+    return HS_SUCCESS;
 #elif defined(ARCH_PPC64EL)
     return HS_SUCCESS;    
 #endif
diff --git a/src/util/arch/arm/cpuid_inline.h b/src/util/arch/arm/cpuid_inline.h
index f8a59af..184bf60 100644
--- a/src/util/arch/arm/cpuid_inline.h
+++ b/src/util/arch/arm/cpuid_inline.h
@@ -39,18 +39,21 @@
 #endif
 #endif
 
+#include <sys/ifunc.h>
+
 #include "ue2common.h"
 #include "util/arch/common/cpuid_flags.h"
 
 static inline
-int check_neon(void) {
+int check_neon(uint64_t hwcap, const __ifunc_arg_t *arg) {
     return 1;
 }
 
+// TODO: probably aarch64 only. how would this work on arm32?
+
 #if defined(__linux__)
 static inline
-int check_sve(void) {
-    unsigned long hwcap = getauxval(AT_HWCAP);
+int check_sve(uint64_t hwcap, const __ifunc_arg_t *arg) {
     if (hwcap & HWCAP_SVE) {
         return 1;
     }
@@ -58,21 +61,26 @@ int check_sve(void) {
 }
 
 static inline
-int check_sve2(void) {
-    unsigned long hwcap2 = getauxval(AT_HWCAP2);
-    if (hwcap2 & HWCAP2_SVE2) {
+int check_sve2(uint64_t hwcap, const __ifunc_arg_t *arg) {
+    if (!(hwcap & _IFUNC_ARG_HWCAP)) {
+        return 0;
+    }
+    if (arg->_size < (3 * sizeof(uint64_t))) {
+        return 0;
+    }
+    if (arg->_hwcap2 & HWCAP2_SVE2) {
         return 1;
     }
     return 0;
 }
 #else
 static inline
-int check_sve(void) {
+int check_sve(uint64_t hwcap, const __ifunc_arg_t *arg) {
     return 0;
 }
 
 static inline
-int check_sve2(void) {
+int check_sve2(uint64_t hwcap, const __ifunc_arg_t *arg) {
     return 0;
 }
 #endif

```
