From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_091/100]_freebsd:_14.1_=E2=86=92_14.2?=
Date: Sat, 05 Apr 2025 08:30:58 +0000
Message-ID: <396255.patch.523f8192dccb@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/523f8192dccbf9bf3050be6bdd24d536c670c5be
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix      |   2 +-
 .../patches/14.1/ath-hal-clang19.patch        | 239 ------------------
 .../patches/14.1/bmake-no-compiler-rt.patch   |  11 -
 .../14.1/compat-fix-typedefs-locations.patch  |  32 ---
 .../patches/14.1/compat-install-dirs.patch    |  40 ---
 .../bsd/freebsd/patches/14.1/fsck-path.patch  |  18 --
 .../14.1/install-bootstrap-Makefile.patch     |  11 -
 .../freebsd/patches/14.1/jail-use-path.patch  | 112 --------
 .../patches/14.1/libc-msun-arch-subdir.patch  |  11 -
 .../14.1/libc-no-force--lcompiler-rt.patch    |  10 -
 .../patches/14.1/libcxxrt-headers.patch       |  11 -
 .../patches/14.1/libelf-bootstrapping.patch   |  13 -
 .../14.1/libifconfig-no-internal.patch        |  36 ---
 .../patches/14.1/libnetbsd-do-install.patch   |  32 ---
 .../14.1/librpcsvc-include-subdir.patch       |  11 -
 .../bsd/freebsd/patches/14.1/localedef.patch  | 158 ------------
 .../freebsd/patches/14.1/makefs-rdev.patch    |  30 ---
 .../patches/14.1/mk-werror-clang19.patch      |  25 --
 .../bsd/freebsd/patches/14.1/mk.patch         | 154 -----------
 .../freebsd/patches/14.1/mkimg-openbsd.patch  |  44 ----
 .../freebsd/patches/14.1/mount-use-path.patch |  18 --
 .../freebsd/patches/14.1/mtree-Makefile.patch |  13 -
 .../14.1/no-perms-BSD.include.dist.patch      |  11 -
 .../bsd/freebsd/patches/14.1/rc-user.patch    |  17 --
 .../patches/14.1/rtld-elf-symlink.patch       |  13 -
 .../14.1/rtld-no-force--lcompiler-rt.patch    |  10 -
 .../14.1/sys-cdefs-static-assert.patch        |  41 ---
 .../freebsd/patches/14.1/sys-gnu-date.patch   |  13 -
 .../14.1/sys-no-explicit-intrinsics-dep.patch |  42 ---
 .../freebsd/patches/14.1/tinfo-host-cc.patch  |  15 --
 .../patches/14.2/bmake-no-compiler-rt.patch   |  11 +
 .../14.2/compat-fix-typedefs-locations.patch  |  32 +++
 .../patches/14.2/compat-install-dirs.patch    |  40 +++
 .../bsd/freebsd/patches/14.2/fsck-path.patch  |  18 ++
 .../14.2/install-bootstrap-Makefile.patch     |  11 +
 .../freebsd/patches/14.2/jail-use-path.patch  | 112 ++++++++
 .../patches/14.2/libc-msun-arch-subdir.patch  |  11 +
 .../14.2/libc-no-force--lcompiler-rt.patch    |  10 +
 .../patches/14.2/libcxxrt-headers.patch       |  11 +
 .../patches/14.2/libelf-bootstrapping.patch   |  13 +
 .../14.2/libifconfig-no-internal.patch        |  36 +++
 .../patches/14.2/libnetbsd-do-install.patch   |  32 +++
 .../14.2/librpcsvc-include-subdir.patch       |  11 +
 .../bsd/freebsd/patches/14.2/localedef.patch  | 158 ++++++++++++
 .../freebsd/patches/14.2/makefs-rdev.patch    |  30 +++
 .../bsd/freebsd/patches/14.2/mk.patch         | 154 +++++++++++
 .../freebsd/patches/14.2/mkimg-openbsd.patch  |  44 ++++
 .../freebsd/patches/14.2/mount-use-path.patch |  18 ++
 .../freebsd/patches/14.2/mtree-Makefile.patch |  13 +
 .../14.2/no-perms-BSD.include.dist.patch      |  11 +
 .../bsd/freebsd/patches/14.2/rc-user.patch    |  17 ++
 .../patches/14.2/rtld-elf-symlink.patch       |  13 +
 .../14.2/rtld-no-force--lcompiler-rt.patch    |  10 +
 .../freebsd/patches/14.2/sys-gnu-date.patch   |  13 +
 .../14.2/sys-no-explicit-intrinsics-dep.patch |  42 +++
 .../freebsd/patches/14.2/tinfo-host-cc.patch  |  15 ++
 pkgs/os-specific/bsd/freebsd/pkgs/libspl.nix  |   2 +
 pkgs/os-specific/bsd/freebsd/pkgs/source.nix  |   6 +
 .../os-specific/bsd/freebsd/pkgs/uudecode.nix |   6 -
 pkgs/os-specific/bsd/freebsd/versions.json    | 183 +++++++++++---
 60 files changed, 1040 insertions(+), 1236 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/ath-hal-clang19.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libelf-bootstrapping.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/makefs-rdev.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mk-werror-clang19.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mk.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-elf-symlink.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/bmake-no-compiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/compat-fix-typedefs-locations.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/compat-install-dirs.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/fsck-path.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/install-bootstrap-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libc-msun-arch-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libc-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libcxxrt-headers.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libelf-bootstrapping.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libifconfig-no-internal.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/libnetbsd-do-install.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/librpcsvc-include-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/localedef.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/makefs-rdev.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/mk.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/mkimg-openbsd.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/mount-use-path.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/mtree-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/no-perms-BSD.include.dist.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/rc-user.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-elf-symlink.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/sys-gnu-date.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/sys-no-explicit-intrinsics-dep.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/tinfo-host-cc.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/uudecode.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index ac4809d7a2fe..91fbd2aa0b68 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -3,7 +3,7 @@
   generateSplicesForMkScope,
   callPackage,
   attributePathToSplice ? [ "freebsd" ],
-  branch ? "release/14.1.0",
+  branch ? "release/14.2.0",
 }:
 
 let
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/ath-hal-clang19.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/ath-hal-clang19.patch
deleted file mode 100644
index 09a64e1a3edd..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/ath-hal-clang19.patch
+++ /dev/null
@@ -1,239 +0,0 @@
-commit 36d486cc2ecdb9c290dba65bd5668b7e50d0d822
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Wed Jul 31 11:43:50 2024 +0200
-
-    Fix enum warning in ath_hal's ar9002
-    
-    This fixes a clang 19 warning:
-    
-        sys/dev/ath/ath_hal/ar9002/ar9285_btcoex.c:57:32: error: comparison of different enumeration types ('HAL_BOOL' and 'HAL_ANT_SETTING') [-Werror,-Wenum-compare]
-           57 |             (AH5212(ah)->ah_diversity != HAL_ANT_VARIABLE)) {
-              |              ~~~~~~~~~~~~~~~~~~~~~~~~ ^  ~~~~~~~~~~~~~~~~
-    
-    The `ah_diversity` field of `struct ath_hal_5212` is of type `HAL_BOOL`,
-    not the enum type `HAL_ANT_SETTING`. In other code, `ah_diversity` is
-    set to `AH_TRUE` whenever the related field `ah_antControl` is set to
-    `HAL_ANT_VARIABLE`.
-    
-    It is not entirely clear to me what the intended statement is here: the
-    test as it is written now compares the enum value 0 to `ah_diversity`,
-    so in effect it enables the following block whenever `ah_diversity` is
-    `AH_TRUE`. Write it like that, to avoid the compiler warning.
-    
-    MFC after:      3 days
-
-diff --git a/sys/dev/ath/ath_hal/ar9002/ar9285_btcoex.c b/sys/dev/ath/ath_hal/ar9002/ar9285_btcoex.c
-index 01a224cbbfe9..fb2700771ffa 100644
---- a/sys/dev/ath/ath_hal/ar9002/ar9285_btcoex.c
-+++ b/sys/dev/ath/ath_hal/ar9002/ar9285_btcoex.c
-@@ -54,7 +54,7 @@ ar9285BTCoexAntennaDiversity(struct ath_hal *ah)
- 	    !! (ahp->ah_btCoexFlag & HAL_BT_COEX_FLAG_ANT_DIV_ENABLE));
- 
- 	if ((ahp->ah_btCoexFlag & HAL_BT_COEX_FLAG_ANT_DIV_ALLOW) ||
--	    (AH5212(ah)->ah_diversity != HAL_ANT_VARIABLE)) {
-+	    (AH5212(ah)->ah_diversity == AH_TRUE)) {
- 	if ((ahp->ah_btCoexFlag & HAL_BT_COEX_FLAG_ANT_DIV_ENABLE) &&
- 	     (AH5212(ah)->ah_antControl == HAL_ANT_VARIABLE)) {
- 		/* Enable antenna diversity */
-commit 82246ac5d890e031c9978052e5a431e0960182d5
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Wed Jul 31 11:37:20 2024 +0200
-
-    Fix enum warnings in ath_hal's ar9300
-    
-    This fixes a number of clang 19 warnings:
-    
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300_eeprom.c:709:25: error: comparison of different enumeration types ('HAL_BOOL' and 'HAL_FREQ_BAND') [-Werror,-Wenum-compare]
-          709 |         freq_array[i] = FBIN2FREQ(p_freq_bin[i], is_2ghz);
-              |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h:148:11: note: expanded from macro 'FBIN2FREQ'
-          148 |     (((y) == HAL_FREQ_BAND_2GHZ) ? (2300 + x) : (4800 + 5 * x))
-              |       ~~~ ^  ~~~~~~~~~~~~~~~~~~
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300_eeprom.c:745:25: error: comparison of different enumeration types ('HAL_BOOL' and 'HAL_FREQ_BAND') [-Werror,-Wenum-compare]
-          745 |         freq_array[i] = FBIN2FREQ(p_freq_bin[i], is_2ghz);
-              |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h:148:11: note: expanded from macro 'FBIN2FREQ'
-          148 |     (((y) == HAL_FREQ_BAND_2GHZ) ? (2300 + x) : (4800 + 5 * x))
-              |       ~~~ ^  ~~~~~~~~~~~~~~~~~~
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300_eeprom.c:781:25: error: comparison of different enumeration types ('HAL_BOOL' and 'HAL_FREQ_BAND') [-Werror,-Wenum-compare]
-          781 |         freq_array[i] = FBIN2FREQ(p_freq_bin[i], is_2ghz);
-              |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-        sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h:148:11: note: expanded from macro 'FBIN2FREQ'
-          148 |     (((y) == HAL_FREQ_BAND_2GHZ) ? (2300 + x) : (4800 + 5 * x))
-              |       ~~~ ^  ~~~~~~~~~~~~~~~~~~
-    
-    The `FBIN2FREQ()` and `FREQ2FBIN()` macros in `ar9300eep.h` are invoked
-    in most places around the `ath_hal` code with a (effectively) boolean
-    second argument, corresponding to "is this 2GHz?". But in the code that
-    is warned about, the value `HAL_FREQ_BAND_2GHZ` is of a different
-    non-boolean type, `HAL_FREQ_BAND`.
-    
-    Update the `FBIN2FREQ()` and `FREQ2FBIN()` macros to interpret the
-    second argument as boolean value, and rename the macro parameter names
-    to better describe their meaning.
-    
-    Reviewed by:    adrian, bz
-    MFC after:      3 days
-    Differential Revision: https://reviews.freebsd.org/D46201
-
-diff --git a/sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h b/sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h
-index 9230fd57e2e4..b2a0862c7aee 100644
---- a/sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h
-+++ b/sys/contrib/dev/ath/ath_hal/ar9300/ar9300eep.h
-@@ -142,10 +142,10 @@ enum Ar9300EepromTemplate
- #define OSPREY_EEPMISC_WOW           0x02
- #define OSPREY_CUSTOMER_DATA_SIZE    20
- 
--#define FREQ2FBIN(x,y) \
--    (u_int8_t)(((y) == HAL_FREQ_BAND_2GHZ) ? ((x) - 2300) : (((x) - 4800) / 5))
--#define FBIN2FREQ(x,y) \
--    (((y) == HAL_FREQ_BAND_2GHZ) ? (2300 + x) : (4800 + 5 * x))
-+#define FREQ2FBIN(freq,is_2ghz) \
-+    (u_int8_t)((is_2ghz) ? ((freq) - 2300) : (((freq) - 4800) / 5))
-+#define FBIN2FREQ(freq,is_2ghz) \
-+    ((is_2ghz) ? (2300 + freq) : (4800 + 5 * freq))
- #define OSPREY_MAX_CHAINS            3
- #define OSPREY_ANT_16S               25
- #define OSPREY_FUTURE_MODAL_SZ       6
-commit 1bd66fac35ec27fa64d6158f82fdcbdc26098679
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Wed Jul 31 13:14:17 2024 +0200
-
-    Fix enum warning in isci
-    
-    This fixes a clang 19 warning:
-    
-        sys/dev/isci/scil/scif_sas_smp_remote_device.c:197:26: error: comparison of different enumeration types ('SCI_IO_STATUS' (aka 'enum _SCI_IO_STATUS') and 'enum _SCI_STATUS') [-Werror,-Wenum-compare]
-          197 |    if (completion_status == SCI_FAILURE_RETRY_REQUIRED)
-              |        ~~~~~~~~~~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~
-    
-    The `completion_status` variable is of type `SCI_IO_STATUS`, not
-    `SCI_STATUS`. In this case, we can seamlessly replace the value with
-    `SCI_IO_FAILURE_RETRY_REQUIRED`, which is numerically equal to
-    `SCI_FAILURE_RETRY_REQUIRED`.
-    
-    MFC after:      3 days
-
-diff --git a/sys/dev/isci/scil/scif_sas_smp_remote_device.c b/sys/dev/isci/scil/scif_sas_smp_remote_device.c
-index d6055adc13f9..c72402f66889 100644
---- a/sys/dev/isci/scil/scif_sas_smp_remote_device.c
-+++ b/sys/dev/isci/scil/scif_sas_smp_remote_device.c
-@@ -194,7 +194,7 @@ SCI_STATUS scif_sas_smp_remote_device_decode_smp_response(
- 
-    //if Core set the status of this io to be RETRY_REQUIRED, we should
-    //retry the IO without even decode the response.
--   if (completion_status == SCI_FAILURE_RETRY_REQUIRED)
-+   if (completion_status == SCI_IO_FAILURE_RETRY_REQUIRED)
-    {
-       scif_sas_smp_remote_device_continue_current_activity(
-          fw_device, fw_request, SCI_FAILURE_RETRY_REQUIRED
-commit 357378bbdedf24ce2b90e9bd831af4a9db3ec70a
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Wed Jul 31 14:21:25 2024 +0200
-
-    Fix enum warnings in qat
-    
-    This fixes a number of clang 19 warnings:
-    
-        sys/dev/qat/qat_api/common/compression/dc_session.c:154:15: error: comparison of different enumeration types ('enum _CpaBoolean' and 'icp_qat_hw_compression_delayed_match_t') [-Werror,-Wenum-compare]
-          154 |         if (CPA_TRUE == pService->comp_device_data.enableDmm) {
-              |             ~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-        sys/dev/qat/qat_api/common/compression/dc_session.c:285:17: error: comparison of different enumeration types ('enum _CpaBoolean' and 'icp_qat_hw_compression_delayed_match_t') [-Werror,-Wenum-compare]
-          285 |                     (CPA_TRUE == pService->comp_device_data.enableDmm) ?
-              |                      ~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-    
-    The `enableDmm` field of variable `comp_device_data` is of type
-    `icp_qat_hw_compression_delayed_match_t`, not `CpaBoolean`. In this
-    case, we can seamlessly replace the value with
-    `ICP_QAT_HW_COMPRESSION_DELAYED_MATCH_ENABLED`, which is numerically
-    equal to `CPA_TRUE`.
-    
-    MFC after:      3 days
-
-diff --git a/sys/dev/qat/qat_api/common/compression/dc_session.c b/sys/dev/qat/qat_api/common/compression/dc_session.c
-index c92d6eebdc47..60f4410dac32 100644
---- a/sys/dev/qat/qat_api/common/compression/dc_session.c
-+++ b/sys/dev/qat/qat_api/common/compression/dc_session.c
-@@ -151,7 +151,8 @@ dcCompHwBlockPopulate(sal_compression_service_t *pService,
- 	}
- 
- 	/* Set delay match mode */
--	if (CPA_TRUE == pService->comp_device_data.enableDmm) {
-+	if (ICP_QAT_HW_COMPRESSION_DELAYED_MATCH_ENABLED ==
-+	    pService->comp_device_data.enableDmm) {
- 		dmm = ICP_QAT_HW_COMPRESSION_DELAYED_MATCH_ENABLED;
- 	} else {
- 		dmm = ICP_QAT_HW_COMPRESSION_DELAYED_MATCH_DISABLED;
-@@ -282,7 +283,8 @@ dcCompHwBlockPopulateGen4(sal_compression_service_t *pService,
- 		hw_comp_lower_csr.hash_update =
- 		    ICP_QAT_HW_COMP_20_SKIP_HASH_UPDATE_DONT_ALLOW;
- 		hw_comp_lower_csr.edmm =
--		    (CPA_TRUE == pService->comp_device_data.enableDmm) ?
-+		    (ICP_QAT_HW_COMPRESSION_DELAYED_MATCH_ENABLED ==
-+			pService->comp_device_data.enableDmm) ?
- 		    ICP_QAT_HW_COMP_20_EXTENDED_DELAY_MATCH_MODE_EDMM_ENABLED :
- 		    ICP_QAT_HW_COMP_20_EXTENDED_DELAY_MATCH_MODE_EDMM_DISABLED;
- 
-commit 67be1e195acfaec99ce4fffeb17111ce085755f7
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Wed Jul 31 13:01:20 2024 +0200
-
-    Fix enum warning in iavf
-    
-    This fixes a clang 19 warning:
-    
-        sys/dev/iavf/iavf_lib.c:514:39: error: comparison of different enumeration types ('enum virtchnl_vsi_type' and 'enum iavf_vsi_type') [-Werror,-Wenum-compare]
-          514 |                 if (sc->vf_res->vsi_res[i].vsi_type == IAVF_VSI_SRIOV)
-              |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ^  ~~~~~~~~~~~~~~
-    
-    The `vsi_type` field of `struct virtchnl_vsi_resource` is of type `enum
-    virtchnl_vsi_type`, not `enum iavf_vsi_type`. In this case, we can
-    seamlessly replace the value with `VIRTCHNL_VSI_SRIOV`, which is
-    numerically equal to `IAVF_VSI_SRIOV`.
-    
-    MFC after:      3 days
-
-diff --git a/sys/dev/iavf/iavf_lib.c b/sys/dev/iavf/iavf_lib.c
-index 883a722b3a03..f80e3765448f 100644
---- a/sys/dev/iavf/iavf_lib.c
-+++ b/sys/dev/iavf/iavf_lib.c
-@@ -511,7 +511,7 @@ iavf_get_vsi_res_from_vf_res(struct iavf_sc *sc)
- 
- 	for (int i = 0; i < sc->vf_res->num_vsis; i++) {
- 		/* XXX: We only use the first VSI we find */
--		if (sc->vf_res->vsi_res[i].vsi_type == IAVF_VSI_SRIOV)
-+		if (sc->vf_res->vsi_res[i].vsi_type == VIRTCHNL_VSI_SRIOV)
- 			sc->vsi_res = &sc->vf_res->vsi_res[i];
- 	}
- 	if (!sc->vsi_res) {
-commit 6f25b46721a18cf4f036d041e7e5d275800a00b3
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Tue Jul 30 20:31:47 2024 +0200
-
-    Fix enum warning in heimdal
-    
-    This fixes a clang 19 warning:
-    
-    crypto/heimdal/lib/krb5/deprecated.c:75:17: error: comparison of different enumeration types ('krb5_keytype' (aka 'enum ENCTYPE') and 'enum krb5_keytype_old') [-Werror,-Wenum-compare]
-       75 |     if (keytype != KEYTYPE_DES || context->etypes_des == NULL)
-          |         ~~~~~~~ ^  ~~~~~~~~~~~
-    
-    In https://github.com/heimdal/heimdal/commit/3bebbe5323 this was solved
-    by adding a cast. That commit is rather large, so I'm only applying the
-    one-liner here.
-    
-    MFC after:      3 days
-
-diff --git a/crypto/heimdal/lib/krb5/deprecated.c b/crypto/heimdal/lib/krb5/deprecated.c
-index e7c0105ebf7f..02cf7614f932 100644
---- a/crypto/heimdal/lib/krb5/deprecated.c
-+++ b/crypto/heimdal/lib/krb5/deprecated.c
-@@ -72,7 +72,7 @@ krb5_keytype_to_enctypes_default (krb5_context context,
-     unsigned int i, n;
-     krb5_enctype *ret;
- 
--    if (keytype != KEYTYPE_DES || context->etypes_des == NULL)
-+    if (keytype != (krb5_keytype)KEYTYPE_DES || context->etypes_des == NULL)
- 	return krb5_keytype_to_enctypes (context, keytype, len, val);
- 
-     for (n = 0; context->etypes_des[n]; ++n)
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
deleted file mode 100644
index f43d87c01e54..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/bmake-no-compiler-rt.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
-+++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
-@@ -392,7 +392,7 @@
- _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
- # The libc dependencies are not strictly needed but are defined to make the
- # assert happy.
--_DP_c=		compiler_rt
-+_DP_c=		
- # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
- # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
- .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
deleted file mode 100644
index 3336a2504e58..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-fix-typedefs-locations.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/tools/build/cross-build/include/common/sys/_types.h
-+++ b/tools/build/cross-build/include/common/sys/_types.h
-@@ -47,3 +47,6 @@
-  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
-  */
- typedef __builtin_va_list __va_list;
-+
-+typedef __UINTPTR_TYPE__ __uintptr_t;
-+typedef __INTPTR_TYPE__ __intptr_t;
---- a/tools/build/cross-build/include/common/sys/types.h
-+++ b/tools/build/cross-build/include/common/sys/types.h
-@@ -49,9 +49,6 @@
- #include <sys/sysmacros.h>
- #endif
- 
--typedef __UINTPTR_TYPE__ __uintptr_t;
--typedef __INTPTR_TYPE__ __intptr_t;
--
- /* needed for gencat */
- typedef int __nl_item;
- 
---- a/tools/build/cross-build/include/linux/sys/types.h
-+++ b/tools/build/cross-build/include/linux/sys/types.h
-@@ -39,6 +39,8 @@
- 
- #include_next <sys/types.h>
- 
-+#include <sys/_types.h>
-+
- #ifndef __size_t
- typedef __SIZE_TYPE__ __size_t;
- #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
deleted file mode 100644
index 4bc21cf8eb14..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/compat-install-dirs.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
---- a/tools/build/Makefile
-+++ b/tools/build/Makefile
-@@ -327,14 +327,14 @@ host-symlinks:
- # and cross-tools stages. We do this here using mkdir since mtree may not exist
- # yet (this happens if we are crossbuilding from Linux/Mac).
- INSTALLDIR_LIST= \
--	bin \
--	lib/geom \
--	usr/include/casper \
--	usr/include/private/ucl \
--	usr/include/private/zstd \
--	usr/lib \
--	usr/libdata/pkgconfig \
--	usr/libexec
-+	${BINDIR} \
-+	${LIBDIR}/geom \
-+	${INCLUDEDIR}/casper \
-+	${INCLUDEDIR}/private/ucl \
-+	${INCLUDEDIR}/private/zstd \
-+	${LIBDIR} \
-+	${LIBDIR}/libdata/pkgconfig \
-+	${LIBEXECDIR}
- 
- installdirs:
- 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
--	ln -sfn bin ${DESTDIR}/sbin
--	ln -sfn ../bin ${DESTDIR}/usr/bin
--	ln -sfn ../bin ${DESTDIR}/usr/sbin
-+	ln -sfn bin ${DESTDIR}/${SBINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${BINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
- .for _group in ${INCSGROUPS:NINCS}
- 	mkdir -p "${DESTDIR}/${${_group}DIR}"
- .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
deleted file mode 100644
index d1e49d20103b..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/fsck-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/sbin/fsck/fsck.c b/sbin/fsck/fsck.c
-index 3757ed062ba5..584ada116386 100644
---- a/sbin/fsck/fsck.c
-+++ b/sbin/fsck/fsck.c
-@@ -375,11 +375,8 @@ checkfs(const char *pvfstype, const char *spec, const char *mntpt,
- 			_exit(0);
- 
- 		/* Go find an executable. */
--		execvP(execbase, _PATH_SYSPATH, __DECONST(char * const *, argv));
--		if (spec)
--			warn("exec %s for %s in %s", execbase, spec, _PATH_SYSPATH);
--		else
--			warn("exec %s in %s", execbase, _PATH_SYSPATH);
-+		execvp(execbase, __DECONST(char * const *, argv));
-+		warn("exec %s not found", execbase);
- 		_exit(1);
- 		/* NOTREACHED */
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
deleted file mode 100644
index a69c5501ddd1..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/install-bootstrap-Makefile.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
-+++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
-@@ -14,7 +14,7 @@
- CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
- 
- LIBADD=		md
--CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
-+CFLAGS+=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
- 
- .ifdef BOOTSTRAPPING
- # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch
deleted file mode 100644
index 4dc65933e375..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch
+++ /dev/null
@@ -1,112 +0,0 @@
-In a NixOS-like system, it doesn't make sense to hardcode these absolute paths.
-They even already use execvp!
-
-diff --git a/usr.sbin/jail/command.c b/usr.sbin/jail/command.c
-index 9eabcc5ff53c..2024f6bfb97a 100644
---- a/usr.sbin/jail/command.c
-+++ b/usr.sbin/jail/command.c
-@@ -363,7 +363,7 @@ run_command(struct cfjail *j)
- 		}
- 
- 		argv = alloca((8 + argc) * sizeof(char *));
--		argv[0] = _PATH_IFCONFIG;
-+		argv[0] = "ifconfig";
- 		if ((cs = strchr(val, '|'))) {
- 			argv[1] = acs = alloca(cs - val + 1);
- 			strlcpy(acs, val, cs - val + 1);
-@@ -420,7 +420,7 @@ run_command(struct cfjail *j)
- 		}
- 
- 		argv = alloca((8 + argc) * sizeof(char *));
--		argv[0] = _PATH_IFCONFIG;
-+		argv[0] = "ifconfig";
- 		if ((cs = strchr(val, '|'))) {
- 			argv[1] = acs = alloca(cs - val + 1);
- 			strlcpy(acs, val, cs - val + 1);
-@@ -454,7 +454,7 @@ run_command(struct cfjail *j)
- 
- 	case IP_VNET_INTERFACE:
- 		argv = alloca(5 * sizeof(char *));
--		argv[0] = _PATH_IFCONFIG;
-+		argv[0] = "ifconfig";
- 		argv[1] = comstring->s;
- 		argv[2] = down ? "-vnet" : "vnet";
- 		jidstr = string_param(j->intparams[KP_JID]);
-@@ -490,7 +490,7 @@ run_command(struct cfjail *j)
- 		if (down) {
- 			argv[4] = NULL;
- 			argv[3] = argv[1];
--			argv[0] = "/sbin/umount";
-+			argv[0] = "umount";
- 		} else {
- 			if (argc == 4) {
- 				argv[7] = NULL;
-@@ -503,7 +503,7 @@ run_command(struct cfjail *j)
- 				argv[4] = argv[1];
- 				argv[3] = argv[0];
- 			}
--			argv[0] = _PATH_MOUNT;
-+			argv[0] = "mount";
- 		}
- 		argv[1] = "-t";
- 		break;
-@@ -521,11 +521,11 @@ run_command(struct cfjail *j)
- 		    down ? "devfs" : NULL) < 0)
- 			return -1;
- 		if (down) {
--			argv[0] = "/sbin/umount";
-+			argv[0] = "umount";
- 			argv[1] = devpath;
- 			argv[2] = NULL;
- 		} else {
--			argv[0] = _PATH_MOUNT;
-+			argv[0] = "mount";
- 			argv[1] = "-t";
- 			argv[2] = "devfs";
- 			ruleset = string_param(j->intparams[KP_DEVFS_RULESET]);
-@@ -552,11 +552,11 @@ run_command(struct cfjail *j)
- 		    down ? "fdescfs" : NULL) < 0)
- 			return -1;
- 		if (down) {
--			argv[0] = "/sbin/umount";
-+			argv[0] = "umount";
- 			argv[1] = devpath;
- 			argv[2] = NULL;
- 		} else {
--			argv[0] = _PATH_MOUNT;
-+			argv[0] = "mount";
- 			argv[1] = "-t";
- 			argv[2] = "fdescfs";
- 			argv[3] = ".";
-@@ -578,11 +578,11 @@ run_command(struct cfjail *j)
- 		    down ? "procfs" : NULL) < 0)
- 			return -1;
- 		if (down) {
--			argv[0] = "/sbin/umount";
-+			argv[0] = "umount";
- 			argv[1] = devpath;
- 			argv[2] = NULL;
- 		} else {
--			argv[0] = _PATH_MOUNT;
-+			argv[0] = "mount";
- 			argv[1] = "-t";
- 			argv[2] = "procfs";
- 			argv[3] = ".";
-@@ -610,7 +610,7 @@ run_command(struct cfjail *j)
- 		if ((cs = strpbrk(comstring->s, "!\"$&'()*;<>?[\\]`{|}~")) &&
- 		    !(cs[0] == '&' && cs[1] == '\0')) {
- 			argv = alloca(4 * sizeof(char *));
--			argv[0] = _PATH_BSHELL;
-+			argv[0] = "sh";
- 			argv[1] = "-c";
- 			argv[2] = comstring->s;
- 			argv[3] = NULL;
-@@ -763,7 +763,7 @@ run_command(struct cfjail *j)
- 		setenv("USER", pwd->pw_name, 1);
- 		setenv("HOME", pwd->pw_dir, 1);
- 		setenv("SHELL",
--		    *pwd->pw_shell ? pwd->pw_shell : _PATH_BSHELL, 1);
-+		    *pwd->pw_shell ? pwd->pw_shell : "sh", 1);
- 		if (clean && chdir(pwd->pw_dir) < 0) {
- 			jail_warnx(j, "chdir %s: %s",
- 			    pwd->pw_dir, strerror(errno));
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
deleted file mode 100644
index 4a69e85a986a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-msun-arch-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
- # recording a build dependency
- CFLAGS+= -I${SRCTOP}/lib/libutil
- # Same issue with libm
--MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
-+MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
- # unfortunately msun/src contains both private and public headers
- CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
- .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
deleted file mode 100644
index 60176fb73cf7..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libc-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
- # Link with static libcompiler_rt.a.
- #
- LDFLAGS+= -nodefaultlibs
--LIBADD+=	compiler_rt
- 
- .if ${MK_SSP} != "no" && \
-     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
deleted file mode 100644
index a1418bd49975..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libcxxrt-headers.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- freebsd/lib/libcxxrt/Makefile	2024-05-30 14:27:42.328086005 -0700
-+++ freebsd/lib/libcxxrt/Makefile.mod	2024-05-30 14:27:48.048014581 -0700
-@@ -19,6 +19,8 @@
- SRCS+=		terminate.cc
- SRCS+=		typeinfo.cc
- 
-+INCS+=cxxabi.h
-+
- WARNS?=		0
- CFLAGS+=	-isystem ${SRCDIR} -nostdinc++
- CXXSTD?=	c++14
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libelf-bootstrapping.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libelf-bootstrapping.patch
deleted file mode 100644
index 96c509b290a0..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libelf-bootstrapping.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lib/libelf/Makefile b/lib/libelf/Makefile
-index c15ce2798a91..d6d8754e2b4f 100644
---- a/lib/libelf/Makefile
-+++ b/lib/libelf/Makefile
-@@ -80,7 +80,7 @@ INCS=		libelf.h gelf.h
- SRCS+=	sys/elf32.h sys/elf64.h sys/elf_common.h
- 
- # Allow bootstrapping elftoolchain on Linux:
--.if defined(BOOTSTRAPPING) && ${.MAKE.OS} == "Linux"
-+.if defined(BOOTSTRAPPING)
- native-elf-format.h:
- 	${ELFTCDIR}/common/native-elf-format > ${.TARGET} || rm ${.TARGET}
- SRCS+=	native-elf-format.h
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
deleted file mode 100644
index a84ca0ff89ff..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libifconfig-no-internal.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
-index 6bdb202bec1d..ebc626901cfc 100644
---- a/lib/libifconfig/Makefile
-+++ b/lib/libifconfig/Makefile
-@@ -1,7 +1,6 @@
- 
- PACKAGE=	lib${LIB}
- LIB=		ifconfig
--INTERNALLIB=	true
- 
- LIBADD=		m
- 
-@@ -36,8 +35,8 @@ SRCS+=	${GEN}
- CLEANFILES+= ${GEN}
- 
- # If libifconfig become public uncomment those two lines
--#INCSDIR=	${INCLUDEDIR}
--#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
-+INCSDIR=	${INCLUDEDIR}
-+INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
- 
- #MAN=		libifconfig.3
- 
-diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
-index 2d80fb31652a..8b08947112e5 100644
---- a/lib/libifconfig/Symbol.map
-+++ b/lib/libifconfig/Symbol.map
-@@ -2,6 +2,8 @@ FBSD_1.6 {
- 	ifconfig_bridge_get_bridge_status;
- 	ifconfig_bridge_free_bridge_status;
- 	ifconfig_carp_get_info;
-+	ifconfig_carp_get_vhid;
-+	ifconfig_carp_set_info;
- 	ifconfig_close;
- 	ifconfig_create_interface;
- 	ifconfig_create_interface_vlan;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
deleted file mode 100644
index a7bd032d2be5..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/libnetbsd-do-install.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 22710f3d933..22effc848cf 100644
---- a/lib/libnetbsd/Makefile
-+++ b/lib/libnetbsd/Makefile
-@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
- 
- SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
- 
--INTERNALLIB=
-+INCSGROUPS= INCS SYSINCS NETINETINCS
-+
-+INCS+= \
-+	glob.h \
-+	pthread.h \
-+	rmd160.h \
-+	sha1.h \
-+	sha2.h \
-+	stdlib.h \
-+	util.h
-+
-+SYSINCSDIR= ${INCLUDEDIR}/sys
-+SYSINCS+= \
-+	sys/cdefs.h \
-+	sys/event.h \
-+	sys/types.h \
-+	sys/wait.h
-+
-+NETINETINCSDIR= ${INCLUDEDIR}/netinet
-+NETINETINCS+= \
-+	netinet/in.h
- 
- .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
deleted file mode 100644
index 38e06682869f..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/librpcsvc-include-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/librpcsvc/Makefile
-+++ b/lib/librpcsvc/Makefile
-@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
- 
- RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
- 
--INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
-+INCDIRS= -I${INCLUDEDIR}/rpcsvc
- 
- CFLAGS+= -DYP ${INCDIRS}
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
deleted file mode 100644
index 4800879ab0bd..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/localedef.patch
+++ /dev/null
@@ -1,158 +0,0 @@
-diff --git a/include/_ctype.h b/include/_ctype.h
-index 91e6b1d14f6b..a6896b598da3 100644
---- a/include/_ctype.h
-+++ b/include/_ctype.h
-@@ -44,7 +44,7 @@
- #define	__CTYPE_H_
- 
- #include <sys/cdefs.h>
--#include <sys/_types.h>
-+#include <sys/types.h>
- 
- #define	_CTYPE_A	0x00000100L		/* Alpha */
- #define	_CTYPE_C	0x00000200L		/* Control */
-diff --git a/lib/libc/locale/collate.h b/lib/libc/locale/collate.h
-index 2d3723b49f5b..6bbff732b9d7 100644
---- a/lib/libc/locale/collate.h
-+++ b/lib/libc/locale/collate.h
-@@ -36,6 +36,7 @@
- #ifndef _COLLATE_H_
- #define        _COLLATE_H_
- 
-+#include <stdint.h>
- #include <sys/types.h>
- #include <limits.h>
- #include "xlocale_private.h"
-diff --git a/usr.bin/localedef/charmap.c b/usr.bin/localedef/charmap.c
-index 44b7e3292eae..79c30b7cf372 100644
---- a/usr.bin/localedef/charmap.c
-+++ b/usr.bin/localedef/charmap.c
-@@ -31,6 +31,7 @@
- /*
-  * CHARMAP file handling for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/collate.c b/usr.bin/localedef/collate.c
-index 2a080773a95e..3f0030c638f5 100644
---- a/usr.bin/localedef/collate.c
-+++ b/usr.bin/localedef/collate.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_COLLATE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/ctype.c b/usr.bin/localedef/ctype.c
-index ab7b76e57b2d..846c6d6480a8 100644
---- a/usr.bin/localedef/ctype.c
-+++ b/usr.bin/localedef/ctype.c
-@@ -32,6 +32,7 @@
- /*
-  * LC_CTYPE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/tree.h>
- 
-diff --git a/usr.bin/localedef/localedef.c b/usr.bin/localedef/localedef.c
-index 5ff146d6f655..ed69aa1f0c0e 100644
---- a/usr.bin/localedef/localedef.c
-+++ b/usr.bin/localedef/localedef.c
-@@ -32,7 +32,7 @@
-  * POSIX localedef.
-  */
- #include <sys/cdefs.h>
--#include <sys/endian.h>
-+#include <endian.h>
- #include <sys/stat.h>
- #include <sys/types.h>
- 
-diff --git a/usr.bin/localedef/messages.c b/usr.bin/localedef/messages.c
-index 6b8eb9d684dd..0155821d0e56 100644
---- a/usr.bin/localedef/messages.c
-+++ b/usr.bin/localedef/messages.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MESSAGES database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/monetary.c b/usr.bin/localedef/monetary.c
-index 7a77ac7e256c..7636c4deca1f 100644
---- a/usr.bin/localedef/monetary.c
-+++ b/usr.bin/localedef/monetary.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MONETARY database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/numeric.c b/usr.bin/localedef/numeric.c
-index 5533b7c10e1a..9c47494f815c 100644
---- a/usr.bin/localedef/numeric.c
-+++ b/usr.bin/localedef/numeric.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_NUMERIC database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/parser.y b/usr.bin/localedef/parser.y
-index 23b3b54f8a6e..e01330f0152d 100644
---- a/usr.bin/localedef/parser.y
-+++ b/usr.bin/localedef/parser.y
-@@ -33,6 +33,7 @@
-  * POSIX localedef grammar.
-  */
- 
-+#include <stdint.h>
- #include <wchar.h>
- #include <stdio.h>
- #include <limits.h>
-diff --git a/usr.bin/localedef/scanner.c b/usr.bin/localedef/scanner.c
-index c6d45a993f28..b17670ef4b4a 100644
---- a/usr.bin/localedef/scanner.c
-+++ b/usr.bin/localedef/scanner.c
-@@ -32,6 +32,7 @@
-  * This file contains the "scanner", which tokenizes the input files
-  * for localedef for processing by the higher level grammar processor.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/time.c b/usr.bin/localedef/time.c
-index 7a56e244c921..0e409a742d0a 100644
---- a/usr.bin/localedef/time.c
-+++ b/usr.bin/localedef/time.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_TIME database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/wide.c b/usr.bin/localedef/wide.c
-index 062e120e6912..a199cddb198d 100644
---- a/usr.bin/localedef/wide.c
-+++ b/usr.bin/localedef/wide.c
-@@ -34,6 +34,7 @@
-  * to the wide character forms used internally by libc.  Unfortunately,
-  * this approach means that we need a method for each and every encoding.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <ctype.h>
- #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/makefs-rdev.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/makefs-rdev.patch
deleted file mode 100644
index 5d89942c2aae..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/makefs-rdev.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-The freebsd makefs code is imported directly from netbsd, with minor changes.
-One of these changes is commenting out a piece of code we need in order to
-cross-build filesystem images for openbsd with nix: the ability to copy device
-node information from an mtree. This is especially important in nix because the
-only other way to generate device nodes is to have them be resident on the
-build system's filesystem, which is not possible without root, and openbsd does
-not have a devfs and requires that all device nodes are simply present on the
-root filesystem in order to boot.
-
-Uncomment it.
-
-diff --git a/usr.sbin/makefs/walk.c b/usr.sbin/makefs/walk.c
-index 56e2d19c6f00..c3bf8faac2aa 100644
---- a/usr.sbin/makefs/walk.c
-+++ b/usr.sbin/makefs/walk.c
-@@ -540,12 +540,12 @@ apply_specentry(const char *dir, NODE *specnode, fsnode *dirnode)
- 		dirnode->inode->st.st_flags = specnode->st_flags;
- 	}
- #endif
--/*	if (specnode->flags & F_DEV) {
-+	if (specnode->flags & F_DEV) {
- 		ASEPRINT("rdev", "%#llx",
- 		    (unsigned long long)dirnode->inode->st.st_rdev,
- 		    (unsigned long long)specnode->st_rdev);
- 		dirnode->inode->st.st_rdev = specnode->st_rdev;
--	}*/
-+	}
- #undef ASEPRINT
- 
- 	dirnode->flags |= FSNODE_F_HASSPEC;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mk-werror-clang19.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mk-werror-clang19.patch
deleted file mode 100644
index 5bc224eaa97e..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/mk-werror-clang19.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-commit d575077527d448ee45b923fa8c6b0cb7216ca5c5
-Author: Dimitry Andric <dim@FreeBSD.org>
-Date:   Tue Jul 30 20:28:51 2024 +0200
-
-    bsd.sys.mk: for clang >= 19, similar to gcc >= 8.1, turn off -Werror for
-    -Wcast-function-type-mismatch.
-    
-    PR:             280562
-    MFC after:      1 month
-
-diff --git a/share/mk/bsd.sys.mk b/share/mk/bsd.sys.mk
-index 52c3d07746c7..1934a79a5427 100644
---- a/share/mk/bsd.sys.mk
-+++ b/share/mk/bsd.sys.mk
-@@ -88,6 +88,10 @@ CWARNFLAGS.clang+=	-Wno-unused-const-variable
- .if ${COMPILER_TYPE} == "clang" && ${COMPILER_VERSION} >= 150000
- CWARNFLAGS.clang+=	-Wno-error=unused-but-set-parameter
- .endif
-+.if ${COMPILER_TYPE} == "clang" && ${COMPILER_VERSION} >= 190000
-+# Similar to gcc >= 8.1 -Wno-error=cast-function-type below
-+CWARNFLAGS.clang+=	-Wno-error=cast-function-type-mismatch
-+.endif
- .endif # WARNS <= 6
- .if ${WARNS} <= 3
- CWARNFLAGS.clang+=	-Wno-tautological-compare -Wno-unused-value\
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mk.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mk.patch
deleted file mode 100644
index 51f772ded2ee..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/mk.patch
+++ /dev/null
@@ -1,154 +0,0 @@
-diff --git a/share/mk/bsd.incs.mk b/share/mk/bsd.incs.mk
-index df4cf4641141..a87c7f9db03a 100644
---- a/share/mk/bsd.incs.mk
-+++ b/share/mk/bsd.incs.mk
-@@ -63,8 +63,8 @@ stage_includes: stage_as.${header:T}
- 
- installincludes: _${group}INS_${header:T}
- _${group}INS_${header:T}: ${header}
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -C -o ${${group}OWN_${.ALLSRC:T}} \
--	    -g ${${group}GRP_${.ALLSRC:T}} -m ${${group}MODE_${.ALLSRC:T}} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -C \
-+	    -m ${${group}MODE_${.ALLSRC:T}} \
- 	    ${.ALLSRC} \
- 	    ${DESTDIR}${${group}DIR_${.ALLSRC:T}}/${${group}NAME_${.ALLSRC:T}}
- .else
-@@ -78,10 +78,10 @@ stage_includes: stage_files.${group}
- installincludes: _${group}INS
- _${group}INS: ${_${group}INCS}
- .if defined(${group}NAME)
--	${INSTALL} ${${group}TAG_ARGS} -C -o ${${group}OWN} -g ${${group}GRP} -m ${${group}MODE} \
-+	${INSTALL} ${${group}TAG_ARGS} -C -m ${${group}MODE} \
- 	    ${.ALLSRC} ${DESTDIR}${${group}DIR}/${${group}NAME}
- .else
--	${INSTALL} ${${group}TAG_ARGS} -C -o ${${group}OWN} -g ${${group}GRP} -m ${${group}MODE} \
-+	${INSTALL} ${${group}TAG_ARGS} -C -m ${${group}MODE} \
- 	    ${.ALLSRC} ${DESTDIR}${${group}DIR}/
- .endif
- .endif # !empty(_${group}INCS)
-diff --git a/share/mk/bsd.lib.mk b/share/mk/bsd.lib.mk
-index 5f328d5378ca..264bbcc84ffb 100644
---- a/share/mk/bsd.lib.mk
-+++ b/share/mk/bsd.lib.mk
-@@ -242,7 +242,7 @@ PO_FLAG=-pg
- _LIBDIR:=${LIBDIR}
- _SHLIBDIR:=${SHLIBDIR}
- 
--.if defined(SHLIB_NAME)
-+.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
- .if ${MK_DEBUG_FILES} != "no"
- SHLIB_NAME_FULL=${SHLIB_NAME}.full
- # Use ${DEBUGDIR} for base system debug files, else .debug subdirectory
-@@ -277,7 +277,7 @@ LDFLAGS+=	-Wl,--undefined-version
- .endif
- .endif
- 
--.if defined(LIB) && !empty(LIB) || defined(SHLIB_NAME)
-+.if defined(LIB) && !empty(LIB) || (defined(SHLIB_NAME) && !empty(SHLIB_NAME))
- OBJS+=		${SRCS:N*.h:${OBJS_SRCS_FILTER:ts:}:S/$/.o/}
- BCOBJS+=	${SRCS:N*.[hsS]:N*.asm:${OBJS_SRCS_FILTER:ts:}:S/$/.bco/g}
- LLOBJS+=	${SRCS:N*.[hsS]:N*.asm:${OBJS_SRCS_FILTER:ts:}:S/$/.llo/g}
-@@ -320,14 +320,14 @@ lib${LIB_PRIVATE}${LIB}.ll: ${LLOBJS}
- CLEANFILES+=	lib${LIB_PRIVATE}${LIB}.bc lib${LIB_PRIVATE}${LIB}.ll
- .endif
- 
--.if defined(SHLIB_NAME) || \
-+.if (defined(SHLIB_NAME) && !empty(SHLIB_NAME)) || \
-     defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
- SOBJS+=		${OBJS:.o=.pico}
- DEPENDOBJS+=	${SOBJS}
- CLEANFILES+=	${SOBJS}
- .endif
- 
--.if defined(SHLIB_NAME)
-+.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
- _LIBS+=		${SHLIB_NAME}
- 
- SOLINKOPTS+=	-shared -Wl,-x
-@@ -435,7 +435,7 @@ all: all-man
- CLEANFILES+=	${_LIBS}
- 
- _EXTRADEPEND:
--.if !defined(NO_EXTRADEPEND) && defined(SHLIB_NAME)
-+.if !defined(NO_EXTRADEPEND) && defined(SHLIB_NAME) && !empty(SHLIB_NAME)
- .if defined(DPADD) && !empty(DPADD)
- 	echo ${SHLIB_NAME_FULL}: ${DPADD} >> ${DEPENDFILE}
- .endif
-@@ -482,7 +482,7 @@ _SHLINSTALLFLAGS:=	${_SHLINSTALLFLAGS${ie}}
- installpcfiles: installpcfiles-${pcfile}
- 
- installpcfiles-${pcfile}: ${pcfile}
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} \
- 	    ${.ALLSRC} ${DESTDIR}${LIBDATADIR}/pkgconfig/
- .endfor
-@@ -494,28 +494,28 @@ realinstall: _libinstall installpcfiles
- .ORDER: beforeinstall _libinstall
- _libinstall:
- .if defined(LIB) && !empty(LIB) && ${MK_INSTALLLIB} != "no"
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} lib${LIB_PRIVATE}${LIB}${_STATICLIB_SUFFIX}.a ${DESTDIR}${_LIBDIR}/
- .if ${MK_PROFILE} != "no"
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} lib${LIB_PRIVATE}${LIB}_p.a ${DESTDIR}${_LIBDIR}/
- .endif
- .endif
--.if defined(SHLIB_NAME)
--	${INSTALL} ${TAG_ARGS} ${STRIP} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
-+	${INSTALL} ${TAG_ARGS} ${STRIP} -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} ${_SHLINSTALLFLAGS} \
- 	    ${SHLIB_NAME} ${DESTDIR}${_SHLIBDIR}/
- .if ${MK_DEBUG_FILES} != "no"
- .if defined(DEBUGMKDIR)
- 	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -d ${DESTDIR}${DEBUGFILEDIR}/
- .endif
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -o ${LIBOWN} -g ${LIBGRP} -m ${DEBUGMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -m ${DEBUGMODE} \
- 	    ${_INSTALLFLAGS} \
- 	    ${SHLIB_NAME}.debug ${DESTDIR}${DEBUGFILEDIR}/
- .endif
- .if defined(SHLIB_LINK)
- .if commands(${SHLIB_LINK:R}.ld)
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -S -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -S -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} ${SHLIB_LINK:R}.ld \
- 	    ${DESTDIR}${_LIBDIR}/${SHLIB_LINK}
- .for _SHLIB_LINK_LINK in ${SHLIB_LDSCRIPT_LINKS}
-@@ -548,7 +548,7 @@ _libinstall:
- .endif # SHLIB_LINK
- .endif # SHIB_NAME
- .if defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
--	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
-+	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
- 	    ${_INSTALLFLAGS} lib${LIB}_pic.a ${DESTDIR}${_LIBDIR}/
- .endif
- .endif # !defined(INTERNALLIB)
-@@ -588,7 +588,7 @@ OBJS_DEPEND_GUESS+= ${SRCS:M*.h}
- OBJS_DEPEND_GUESS.${_S:${OBJS_SRCS_FILTER:ts:}}.po+=	${_S}
- .endfor
- .endif
--.if defined(SHLIB_NAME) || \
-+.if (defined(SHLIB_NAME) && !empty(SHLIB_NAME)) || \
-     defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
- .for _S in ${SRCS:N*.[hly]}
- OBJS_DEPEND_GUESS.${_S:${OBJS_SRCS_FILTER:ts:}}.pico+=	${_S}
-diff --git a/share/mk/bsd.man.mk b/share/mk/bsd.man.mk
-index 04316c46b705..9ad3c8ce70e7 100644
---- a/share/mk/bsd.man.mk
-+++ b/share/mk/bsd.man.mk
-@@ -50,9 +50,9 @@
- .endif
- 
- .if ${MK_MANSPLITPKG} == "no"
--MINSTALL?=	${INSTALL} ${TAG_ARGS} -o ${MANOWN} -g ${MANGRP} -m ${MANMODE}
-+MINSTALL?=	${INSTALL} ${TAG_ARGS} -m ${MANMODE}
- .else
--MINSTALL?=	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},man} -o ${MANOWN} -g ${MANGRP} -m ${MANMODE}
-+MINSTALL?=	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},man} -m ${MANMODE}
- .endif
- 
- CATDIR=		${MANDIR:H:S/$/\/cat/}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch
deleted file mode 100644
index 02f1c904cd88..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/usr.bin/mkimg/gpt.c b/usr.bin/mkimg/gpt.c
-index ed3f008c394f..b4fb98682a4c 100644
---- a/usr.bin/mkimg/gpt.c
-+++ b/usr.bin/mkimg/gpt.c
-@@ -50,6 +50,7 @@ static mkimg_uuid_t gpt_uuid_freebsd_zfs = GPT_ENT_TYPE_FREEBSD_ZFS;
- static mkimg_uuid_t gpt_uuid_mbr = GPT_ENT_TYPE_MBR;
- static mkimg_uuid_t gpt_uuid_ms_basic_data = GPT_ENT_TYPE_MS_BASIC_DATA;
- static mkimg_uuid_t gpt_uuid_prep_boot = GPT_ENT_TYPE_PREP_BOOT;
-+static mkimg_uuid_t gpt_uuid_openbsd_ufs = GPT_ENT_TYPE_OPENBSD_DATA;
- 
- static struct mkimg_alias gpt_aliases[] = {
-     {	ALIAS_EFI, ALIAS_PTR2TYPE(&gpt_uuid_efi) },
-@@ -63,6 +64,7 @@ static struct mkimg_alias gpt_aliases[] = {
-     {	ALIAS_MBR, ALIAS_PTR2TYPE(&gpt_uuid_mbr) },
-     {	ALIAS_NTFS, ALIAS_PTR2TYPE(&gpt_uuid_ms_basic_data) },
-     {	ALIAS_PPCBOOT, ALIAS_PTR2TYPE(&gpt_uuid_prep_boot) },
-+    {	ALIAS_OPENBSD_UFS, ALIAS_PTR2TYPE(&gpt_uuid_openbsd_ufs) },
-     {	ALIAS_NONE, 0 }		/* Keep last! */
- };
- 
-diff --git a/usr.bin/mkimg/scheme.c b/usr.bin/mkimg/scheme.c
-index 85ed94013e8d..00a3432c5328 100644
---- a/usr.bin/mkimg/scheme.c
-+++ b/usr.bin/mkimg/scheme.c
-@@ -56,6 +56,7 @@ static struct {
- 	{ "mbr", ALIAS_MBR },
- 	{ "ntfs", ALIAS_NTFS },
- 	{ "prepboot", ALIAS_PPCBOOT },
-+	{ "openbsd-ufs", ALIAS_OPENBSD_UFS },
- 	{ NULL, ALIAS_NONE }		/* Keep last! */
- };
- 
-diff --git a/usr.bin/mkimg/scheme.h b/usr.bin/mkimg/scheme.h
-index 52614255595f..0c44f8653af2 100644
---- a/usr.bin/mkimg/scheme.h
-+++ b/usr.bin/mkimg/scheme.h
-@@ -45,6 +45,7 @@ enum alias {
- 	ALIAS_MBR,
- 	ALIAS_NTFS,
- 	ALIAS_PPCBOOT,
-+	ALIAS_OPENBSD_UFS,
- 	/* end */
- 	ALIAS_COUNT		/* Keep last! */
- };
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
deleted file mode 100644
index 614c327dda69..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/mount-use-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/sbin/mount/mount.c b/sbin/mount/mount.c
-index 2fcc94e40818..7de6da1bb20e 100644
---- a/sbin/mount/mount.c
-+++ b/sbin/mount/mount.c
-@@ -155,12 +155,9 @@ exec_mountprog(const char *name, const char *execname, char *const argv[])
- 		EXIT(1);
- 	case 0:					/* Child. */
- 		/* Go find an executable. */
--		execvP(execname, _PATH_SYSPATH, argv);
-+		execvp(execname, argv);
- 		if (errno == ENOENT) {
- 			xo_warn("exec %s not found", execname);
--			if (execname[0] != '/') {
--				xo_warnx("in path: %s", _PATH_SYSPATH);
--			}
- 		}
- 		EXIT(1);
- 	default:				/* Parent. */
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
deleted file mode 100644
index 2a6e560d1d28..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/mtree-Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
-+++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
-@@ -10,8 +10,8 @@
- SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
-        verify.c getid.c pack_dev.c only.c
- .if (${HOSTPROG:U} == "")
--DPADD+= ${LIBUTIL}
--LDADD+= -lutil
-+LIBADD+= ${LIBUTIL}
-+#LIBADD+= -lutil
- .endif
-
- CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
deleted file mode 100644
index 985617ee0f45..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/no-perms-BSD.include.dist.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/etc/mtree/BSD.include.dist
-+++ b/etc/mtree/BSD.include.dist
-@@ -3,7 +3,7 @@
- # Please see the file src/etc/mtree/README before making changes to this file.
- #
- 
--/set type=dir uname=root gname=wheel mode=0755
-+/set type=dir
- .
-     arpa
-     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
deleted file mode 100644
index 27e8f9a13f21..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/rc-user.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/libexec/rc/rc b/libexec/rc/rc
-index 0ea61a4b2c0a..d9bfb228224c 100644
---- a/libexec/rc/rc
-+++ b/libexec/rc/rc
-@@ -87,6 +87,12 @@ if ! [ -e ${firstboot_sentinel} ]; then
- 	skip_firstboot="-s firstboot"
- fi
- 
-+if [ -z "$USER_LOGIN" ]; then
-+        skip="$skip -s user"
-+else
-+        skip="$skip -k user"
-+fi
-+
- # Do a first pass to get everything up to $early_late_divider so that
- # we can do a second pass that includes $local_startup directories
- #
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-elf-symlink.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-elf-symlink.patch
deleted file mode 100644
index d23cc82db932..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-elf-symlink.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libexec/rtld-elf/Makefile b/libexec/rtld-elf/Makefile
-index 0dbd2b8aa935..241d7a78e208 100644
---- a/libexec/rtld-elf/Makefile
-+++ b/libexec/rtld-elf/Makefile
-@@ -54,7 +54,7 @@ NO_WCAST_ALIGN=	yes
- INSTALLFLAGS=	-C -b
- PRECIOUSPROG=
- BINDIR=		/libexec
--SYMLINKS=	../..${BINDIR}/${PROG} ${LIBEXECDIR}/${PROG}
-+SYMLINKS=	${BINDIR}/${PROG} ${LIBEXECDIR}/${PROG}
- MLINKS?=	rtld.1 ld-elf.so.1.1 \
- 		rtld.1 ld.so.1
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
deleted file mode 100644
index 45f0d0c51eec..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/rtld-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/libexec/rtld-elf/Makefile
-+++ b/libexec/rtld-elf/Makefile
-@@ -86,7 +86,6 @@ 
- 
- # Some of the required math functions (div & mod) are implemented in
- # libcompiler_rt on some architectures.
--LIBADD+=	compiler_rt
- 
- .include <bsd.prog.mk>
- ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
deleted file mode 100644
index b5a054f124d3..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 22cdafe197ac960c5ce839ef6ec699b59f4b0080 Mon Sep 17 00:00:00 2001
-From: Warner Losh <imp@FreeBSD.org>
-Date: Sat, 20 Jul 2024 09:57:53 -0600
-Subject: cdefs.h: Don't define fallback for _Static_assert
-
-Remove pre 4.6 code to define _Static_assert in terms of _COUNTER.  We
-no longer need to support compilers this old (in fact support for all
-pre gcc 10 compilers has been removed in -current). This is a partial
-MFC of that work because removing this fixes a bug that's oft reported
-with -pedantic-errors and C++98 compilations.
-
-PR: 280382, 276738
-Sponsored by:		Netflix
-
-This is a direct commit to stable/14.
----
- sys/sys/cdefs.h | 9 ---------
- 1 file changed, 9 deletions(-)
-
-diff --git a/sys/sys/cdefs.h b/sys/sys/cdefs.h
-index 19b7d8fe427d..a52864c5db9d 100644
---- a/sys/sys/cdefs.h
-+++ b/sys/sys/cdefs.h
-@@ -277,15 +277,6 @@
- #if (defined(__cplusplus) && __cplusplus >= 201103L) || \
-     __has_extension(cxx_static_assert)
- #define	_Static_assert(x, y)	static_assert(x, y)
--#elif __GNUC_PREREQ__(4,6) && !defined(__cplusplus)
--/* Nothing, gcc 4.6 and higher has _Static_assert built-in */
--#elif defined(__COUNTER__)
--#define	_Static_assert(x, y)	__Static_assert(x, __COUNTER__)
--#define	__Static_assert(x, y)	___Static_assert(x, y)
--#define	___Static_assert(x, y)	typedef char __assert_ ## y[(x) ? 1 : -1] \
--				__unused
--#else
--#define	_Static_assert(x, y)	struct __hack
- #endif
- #endif
- 
--- 
-cgit v1.2.3
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
deleted file mode 100644
index 2356446baf85..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-gnu-date.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
-index c594724d814..d5287c7b992 100644
---- a/sys/conf/newvers.sh
-+++ b/sys/conf/newvers.sh
-@@ -177,7 +177,7 @@ u=${USER:-root}
- d=$(pwd)
- h=${HOSTNAME:-$(hostname)}
- if [ -n "$SOURCE_DATE_EPOCH" ]; then
--	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
-+	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
- 		echo "Invalid SOURCE_DATE_EPOCH" >&2
- 		exit 1
- 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index 5cf926d4519b..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,42 +0,0 @@
---- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
-+++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
-@@ -1,6 +1,5 @@
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -39,8 +38,8 @@
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
deleted file mode 100644
index 6446322a8a0a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.1/tinfo-host-cc.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
-+++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
-@@ -282,10 +282,10 @@
- build-tools: make_hash make_keys
- 
- make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
- 
- make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
- 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
- .endif
- .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/bmake-no-compiler-rt.patch
new file mode 100644
index 000000000000..f43d87c01e54
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/bmake-no-compiler-rt.patch
@@ -0,0 +1,11 @@
+--- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
++++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
+@@ -392,7 +392,7 @@
+ _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
+ # The libc dependencies are not strictly needed but are defined to make the
+ # assert happy.
+-_DP_c=		compiler_rt
++_DP_c=		
+ # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
+ # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
+ .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-fix-typedefs-locations.patch
new file mode 100644
index 000000000000..3336a2504e58
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-fix-typedefs-locations.patch
@@ -0,0 +1,32 @@
+--- a/tools/build/cross-build/include/common/sys/_types.h
++++ b/tools/build/cross-build/include/common/sys/_types.h
+@@ -47,3 +47,6 @@
+  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
+  */
+ typedef __builtin_va_list __va_list;
++
++typedef __UINTPTR_TYPE__ __uintptr_t;
++typedef __INTPTR_TYPE__ __intptr_t;
+--- a/tools/build/cross-build/include/common/sys/types.h
++++ b/tools/build/cross-build/include/common/sys/types.h
+@@ -49,9 +49,6 @@
+ #include <sys/sysmacros.h>
+ #endif
+ 
+-typedef __UINTPTR_TYPE__ __uintptr_t;
+-typedef __INTPTR_TYPE__ __intptr_t;
+-
+ /* needed for gencat */
+ typedef int __nl_item;
+ 
+--- a/tools/build/cross-build/include/linux/sys/types.h
++++ b/tools/build/cross-build/include/linux/sys/types.h
+@@ -39,6 +39,8 @@
+ 
+ #include_next <sys/types.h>
+ 
++#include <sys/_types.h>
++
+ #ifndef __size_t
+ typedef __SIZE_TYPE__ __size_t;
+ #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-install-dirs.patch
new file mode 100644
index 000000000000..4bc21cf8eb14
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/compat-install-dirs.patch
@@ -0,0 +1,40 @@
+diff --git a/tools/build/Makefile b/tools/build/Makefile
+index 948a5f9dfdb..592af84eeae 100644
+--- a/tools/build/Makefile
++++ b/tools/build/Makefile
+@@ -327,14 +327,14 @@ host-symlinks:
+ # and cross-tools stages. We do this here using mkdir since mtree may not exist
+ # yet (this happens if we are crossbuilding from Linux/Mac).
+ INSTALLDIR_LIST= \
+-	bin \
+-	lib/geom \
+-	usr/include/casper \
+-	usr/include/private/ucl \
+-	usr/include/private/zstd \
+-	usr/lib \
+-	usr/libdata/pkgconfig \
+-	usr/libexec
++	${BINDIR} \
++	${LIBDIR}/geom \
++	${INCLUDEDIR}/casper \
++	${INCLUDEDIR}/private/ucl \
++	${INCLUDEDIR}/private/zstd \
++	${LIBDIR} \
++	${LIBDIR}/libdata/pkgconfig \
++	${LIBEXECDIR}
+ 
+ installdirs:
+ 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
+@@ -352,9 +352,9 @@ installdirs:
+ 	    rm -rf "${DESTDIR}/${_dir}"; \
+ 	fi
+ .endfor
+-	ln -sfn bin ${DESTDIR}/sbin
+-	ln -sfn ../bin ${DESTDIR}/usr/bin
+-	ln -sfn ../bin ${DESTDIR}/usr/sbin
++	ln -sfn bin ${DESTDIR}/${SBINDIR}
++	ln -sfn ../bin ${DESTDIR}/${BINDIR}
++	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
+ .for _group in ${INCSGROUPS:NINCS}
+ 	mkdir -p "${DESTDIR}/${${_group}DIR}"
+ .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/fsck-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/fsck-path.patch
new file mode 100644
index 000000000000..d1e49d20103b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/fsck-path.patch
@@ -0,0 +1,18 @@
+diff --git a/sbin/fsck/fsck.c b/sbin/fsck/fsck.c
+index 3757ed062ba5..584ada116386 100644
+--- a/sbin/fsck/fsck.c
++++ b/sbin/fsck/fsck.c
+@@ -375,11 +375,8 @@ checkfs(const char *pvfstype, const char *spec, const char *mntpt,
+ 			_exit(0);
+ 
+ 		/* Go find an executable. */
+-		execvP(execbase, _PATH_SYSPATH, __DECONST(char * const *, argv));
+-		if (spec)
+-			warn("exec %s for %s in %s", execbase, spec, _PATH_SYSPATH);
+-		else
+-			warn("exec %s in %s", execbase, _PATH_SYSPATH);
++		execvp(execbase, __DECONST(char * const *, argv));
++		warn("exec %s not found", execbase);
+ 		_exit(1);
+ 		/* NOTREACHED */
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/install-bootstrap-Makefile.patch
new file mode 100644
index 000000000000..a69c5501ddd1
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/install-bootstrap-Makefile.patch
@@ -0,0 +1,11 @@
+--- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
++++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
+@@ -14,7 +14,7 @@
+ CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
+ 
+ LIBADD=		md
+-CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
++CFLAGS+=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
+ 
+ .ifdef BOOTSTRAPPING
+ # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch
new file mode 100644
index 000000000000..5e254becd142
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch
@@ -0,0 +1,112 @@
+In a NixOS-like system, it doesn't make sense to hardcode these absolute paths.
+They even already use execvp!
+
+diff --git a/usr.sbin/jail/command.c b/usr.sbin/jail/command.c
+index 9004b4729fec..669e85ed847e 100644
+--- a/usr.sbin/jail/command.c
++++ b/usr.sbin/jail/command.c
+@@ -363,7 +363,7 @@ run_command(struct cfjail *j)
+ 		}
+ 
+ 		argv = alloca((8 + argc) * sizeof(char *));
+-		argv[0] = _PATH_IFCONFIG;
++		argv[0] = "ifconfig";
+ 		if ((cs = strchr(val, '|'))) {
+ 			argv[1] = acs = alloca(cs - val + 1);
+ 			strlcpy(acs, val, cs - val + 1);
+@@ -420,7 +420,7 @@ run_command(struct cfjail *j)
+ 		}
+ 
+ 		argv = alloca((8 + argc) * sizeof(char *));
+-		argv[0] = _PATH_IFCONFIG;
++		argv[0] = "ifconfig";
+ 		if ((cs = strchr(val, '|'))) {
+ 			argv[1] = acs = alloca(cs - val + 1);
+ 			strlcpy(acs, val, cs - val + 1);
+@@ -454,7 +454,7 @@ run_command(struct cfjail *j)
+ 
+ 	case IP_VNET_INTERFACE:
+ 		argv = alloca(5 * sizeof(char *));
+-		argv[0] = _PATH_IFCONFIG;
++		argv[0] = "ifconfig";
+ 		argv[1] = comstring->s;
+ 		argv[2] = down ? "-vnet" : "vnet";
+ 		jidstr = string_param(j->intparams[KP_JID]);
+@@ -490,7 +490,7 @@ run_command(struct cfjail *j)
+ 		if (down) {
+ 			argv[4] = NULL;
+ 			argv[3] = argv[1];
+-			argv[0] = "/sbin/umount";
++			argv[0] = "umount";
+ 		} else {
+ 			if (argc == 4) {
+ 				argv[7] = NULL;
+@@ -503,7 +503,7 @@ run_command(struct cfjail *j)
+ 				argv[4] = argv[1];
+ 				argv[3] = argv[0];
+ 			}
+-			argv[0] = _PATH_MOUNT;
++			argv[0] = "mount";
+ 		}
+ 		argv[1] = "-t";
+ 		break;
+@@ -521,11 +521,11 @@ run_command(struct cfjail *j)
+ 		    down ? "devfs" : NULL) < 0)
+ 			return -1;
+ 		if (down) {
+-			argv[0] = "/sbin/umount";
++			argv[0] = "umount";
+ 			argv[1] = devpath;
+ 			argv[2] = NULL;
+ 		} else {
+-			argv[0] = _PATH_MOUNT;
++			argv[0] = "mount";
+ 			argv[1] = "-t";
+ 			argv[2] = "devfs";
+ 			ruleset = string_param(j->intparams[KP_DEVFS_RULESET]);
+@@ -552,11 +552,11 @@ run_command(struct cfjail *j)
+ 		    down ? "fdescfs" : NULL) < 0)
+ 			return -1;
+ 		if (down) {
+-			argv[0] = "/sbin/umount";
++			argv[0] = "umount";
+ 			argv[1] = devpath;
+ 			argv[2] = NULL;
+ 		} else {
+-			argv[0] = _PATH_MOUNT;
++			argv[0] = "mount";
+ 			argv[1] = "-t";
+ 			argv[2] = "fdescfs";
+ 			argv[3] = ".";
+@@ -578,11 +578,11 @@ run_command(struct cfjail *j)
+ 		    down ? "procfs" : NULL) < 0)
+ 			return -1;
+ 		if (down) {
+-			argv[0] = "/sbin/umount";
++			argv[0] = "umount";
+ 			argv[1] = devpath;
+ 			argv[2] = NULL;
+ 		} else {
+-			argv[0] = _PATH_MOUNT;
++			argv[0] = "mount";
+ 			argv[1] = "-t";
+ 			argv[2] = "procfs";
+ 			argv[3] = ".";
+@@ -610,7 +610,7 @@ run_command(struct cfjail *j)
+ 		if ((cs = strpbrk(comstring->s, "!\"$&'()*;<>?[\\]`{|}~")) &&
+ 		    !(cs[0] == '&' && cs[1] == '\0')) {
+ 			argv = alloca(4 * sizeof(char *));
+-			argv[0] = _PATH_BSHELL;
++			argv[0] = "sh";
+ 			argv[1] = "-c";
+ 			argv[2] = comstring->s;
+ 			argv[3] = NULL;
+@@ -763,7 +763,7 @@ run_command(struct cfjail *j)
+ 		setenv("USER", pwd->pw_name, 1);
+ 		setenv("HOME", pwd->pw_dir, 1);
+ 		setenv("SHELL",
+-		    *pwd->pw_shell ? pwd->pw_shell : _PATH_BSHELL, 1);
++		    *pwd->pw_shell ? pwd->pw_shell : "sh", 1);
+ 		if (clean && username && chdir(pwd->pw_dir) < 0) {
+ 			jail_warnx(j, "chdir %s: %s",
+ 			    pwd->pw_dir, strerror(errno));
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-msun-arch-subdir.patch
new file mode 100644
index 000000000000..4a69e85a986a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-msun-arch-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
+ # recording a build dependency
+ CFLAGS+= -I${SRCTOP}/lib/libutil
+ # Same issue with libm
+-MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
++MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
+ # unfortunately msun/src contains both private and public headers
+ CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
+ .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..60176fb73cf7
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libc-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
+ # Link with static libcompiler_rt.a.
+ #
+ LDFLAGS+= -nodefaultlibs
+-LIBADD+=	compiler_rt
+ 
+ .if ${MK_SSP} != "no" && \
+     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libcxxrt-headers.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libcxxrt-headers.patch
new file mode 100644
index 000000000000..a1418bd49975
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libcxxrt-headers.patch
@@ -0,0 +1,11 @@
+--- freebsd/lib/libcxxrt/Makefile	2024-05-30 14:27:42.328086005 -0700
++++ freebsd/lib/libcxxrt/Makefile.mod	2024-05-30 14:27:48.048014581 -0700
+@@ -19,6 +19,8 @@
+ SRCS+=		terminate.cc
+ SRCS+=		typeinfo.cc
+ 
++INCS+=cxxabi.h
++
+ WARNS?=		0
+ CFLAGS+=	-isystem ${SRCDIR} -nostdinc++
+ CXXSTD?=	c++14
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libelf-bootstrapping.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libelf-bootstrapping.patch
new file mode 100644
index 000000000000..96c509b290a0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libelf-bootstrapping.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/libelf/Makefile b/lib/libelf/Makefile
+index c15ce2798a91..d6d8754e2b4f 100644
+--- a/lib/libelf/Makefile
++++ b/lib/libelf/Makefile
+@@ -80,7 +80,7 @@ INCS=		libelf.h gelf.h
+ SRCS+=	sys/elf32.h sys/elf64.h sys/elf_common.h
+ 
+ # Allow bootstrapping elftoolchain on Linux:
+-.if defined(BOOTSTRAPPING) && ${.MAKE.OS} == "Linux"
++.if defined(BOOTSTRAPPING)
+ native-elf-format.h:
+ 	${ELFTCDIR}/common/native-elf-format > ${.TARGET} || rm ${.TARGET}
+ SRCS+=	native-elf-format.h
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libifconfig-no-internal.patch
new file mode 100644
index 000000000000..a84ca0ff89ff
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libifconfig-no-internal.patch
@@ -0,0 +1,36 @@
+diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
+index 6bdb202bec1d..ebc626901cfc 100644
+--- a/lib/libifconfig/Makefile
++++ b/lib/libifconfig/Makefile
+@@ -1,7 +1,6 @@
+ 
+ PACKAGE=	lib${LIB}
+ LIB=		ifconfig
+-INTERNALLIB=	true
+ 
+ LIBADD=		m
+ 
+@@ -36,8 +35,8 @@ SRCS+=	${GEN}
+ CLEANFILES+= ${GEN}
+ 
+ # If libifconfig become public uncomment those two lines
+-#INCSDIR=	${INCLUDEDIR}
+-#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
++INCSDIR=	${INCLUDEDIR}
++INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
+ 
+ #MAN=		libifconfig.3
+ 
+diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
+index 2d80fb31652a..8b08947112e5 100644
+--- a/lib/libifconfig/Symbol.map
++++ b/lib/libifconfig/Symbol.map
+@@ -2,6 +2,8 @@ FBSD_1.6 {
+ 	ifconfig_bridge_get_bridge_status;
+ 	ifconfig_bridge_free_bridge_status;
+ 	ifconfig_carp_get_info;
++	ifconfig_carp_get_vhid;
++	ifconfig_carp_set_info;
+ 	ifconfig_close;
+ 	ifconfig_create_interface;
+ 	ifconfig_create_interface_vlan;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/libnetbsd-do-install.patch
new file mode 100644
index 000000000000..a7bd032d2be5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/libnetbsd-do-install.patch
@@ -0,0 +1,32 @@
+diff --git a/Makefile b/Makefile
+index 22710f3d933..22effc848cf 100644
+--- a/lib/libnetbsd/Makefile
++++ b/lib/libnetbsd/Makefile
+@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
+ 
+ SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
+ 
+-INTERNALLIB=
++INCSGROUPS= INCS SYSINCS NETINETINCS
++
++INCS+= \
++	glob.h \
++	pthread.h \
++	rmd160.h \
++	sha1.h \
++	sha2.h \
++	stdlib.h \
++	util.h
++
++SYSINCSDIR= ${INCLUDEDIR}/sys
++SYSINCS+= \
++	sys/cdefs.h \
++	sys/event.h \
++	sys/types.h \
++	sys/wait.h
++
++NETINETINCSDIR= ${INCLUDEDIR}/netinet
++NETINETINCS+= \
++	netinet/in.h
+ 
+ .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/librpcsvc-include-subdir.patch
new file mode 100644
index 000000000000..38e06682869f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/librpcsvc-include-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/librpcsvc/Makefile
++++ b/lib/librpcsvc/Makefile
+@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
+ 
+ RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
+ 
+-INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
++INCDIRS= -I${INCLUDEDIR}/rpcsvc
+ 
+ CFLAGS+= -DYP ${INCDIRS}
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/localedef.patch
new file mode 100644
index 000000000000..4800879ab0bd
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/localedef.patch
@@ -0,0 +1,158 @@
+diff --git a/include/_ctype.h b/include/_ctype.h
+index 91e6b1d14f6b..a6896b598da3 100644
+--- a/include/_ctype.h
++++ b/include/_ctype.h
+@@ -44,7 +44,7 @@
+ #define	__CTYPE_H_
+ 
+ #include <sys/cdefs.h>
+-#include <sys/_types.h>
++#include <sys/types.h>
+ 
+ #define	_CTYPE_A	0x00000100L		/* Alpha */
+ #define	_CTYPE_C	0x00000200L		/* Control */
+diff --git a/lib/libc/locale/collate.h b/lib/libc/locale/collate.h
+index 2d3723b49f5b..6bbff732b9d7 100644
+--- a/lib/libc/locale/collate.h
++++ b/lib/libc/locale/collate.h
+@@ -36,6 +36,7 @@
+ #ifndef _COLLATE_H_
+ #define        _COLLATE_H_
+ 
++#include <stdint.h>
+ #include <sys/types.h>
+ #include <limits.h>
+ #include "xlocale_private.h"
+diff --git a/usr.bin/localedef/charmap.c b/usr.bin/localedef/charmap.c
+index 44b7e3292eae..79c30b7cf372 100644
+--- a/usr.bin/localedef/charmap.c
++++ b/usr.bin/localedef/charmap.c
+@@ -31,6 +31,7 @@
+ /*
+  * CHARMAP file handling for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/types.h>
+ #include <sys/tree.h>
+diff --git a/usr.bin/localedef/collate.c b/usr.bin/localedef/collate.c
+index 2a080773a95e..3f0030c638f5 100644
+--- a/usr.bin/localedef/collate.c
++++ b/usr.bin/localedef/collate.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_COLLATE database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/types.h>
+ #include <sys/tree.h>
+diff --git a/usr.bin/localedef/ctype.c b/usr.bin/localedef/ctype.c
+index ab7b76e57b2d..846c6d6480a8 100644
+--- a/usr.bin/localedef/ctype.c
++++ b/usr.bin/localedef/ctype.c
+@@ -32,6 +32,7 @@
+ /*
+  * LC_CTYPE database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <sys/tree.h>
+ 
+diff --git a/usr.bin/localedef/localedef.c b/usr.bin/localedef/localedef.c
+index 5ff146d6f655..ed69aa1f0c0e 100644
+--- a/usr.bin/localedef/localedef.c
++++ b/usr.bin/localedef/localedef.c
+@@ -32,7 +32,7 @@
+  * POSIX localedef.
+  */
+ #include <sys/cdefs.h>
+-#include <sys/endian.h>
++#include <endian.h>
+ #include <sys/stat.h>
+ #include <sys/types.h>
+ 
+diff --git a/usr.bin/localedef/messages.c b/usr.bin/localedef/messages.c
+index 6b8eb9d684dd..0155821d0e56 100644
+--- a/usr.bin/localedef/messages.c
++++ b/usr.bin/localedef/messages.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_MESSAGES database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/monetary.c b/usr.bin/localedef/monetary.c
+index 7a77ac7e256c..7636c4deca1f 100644
+--- a/usr.bin/localedef/monetary.c
++++ b/usr.bin/localedef/monetary.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_MONETARY database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/numeric.c b/usr.bin/localedef/numeric.c
+index 5533b7c10e1a..9c47494f815c 100644
+--- a/usr.bin/localedef/numeric.c
++++ b/usr.bin/localedef/numeric.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_NUMERIC database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/parser.y b/usr.bin/localedef/parser.y
+index 23b3b54f8a6e..e01330f0152d 100644
+--- a/usr.bin/localedef/parser.y
++++ b/usr.bin/localedef/parser.y
+@@ -33,6 +33,7 @@
+  * POSIX localedef grammar.
+  */
+ 
++#include <stdint.h>
+ #include <wchar.h>
+ #include <stdio.h>
+ #include <limits.h>
+diff --git a/usr.bin/localedef/scanner.c b/usr.bin/localedef/scanner.c
+index c6d45a993f28..b17670ef4b4a 100644
+--- a/usr.bin/localedef/scanner.c
++++ b/usr.bin/localedef/scanner.c
+@@ -32,6 +32,7 @@
+  * This file contains the "scanner", which tokenizes the input files
+  * for localedef for processing by the higher level grammar processor.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/time.c b/usr.bin/localedef/time.c
+index 7a56e244c921..0e409a742d0a 100644
+--- a/usr.bin/localedef/time.c
++++ b/usr.bin/localedef/time.c
+@@ -31,6 +31,7 @@
+ /*
+  * LC_TIME database generation routines for localedef.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+diff --git a/usr.bin/localedef/wide.c b/usr.bin/localedef/wide.c
+index 062e120e6912..a199cddb198d 100644
+--- a/usr.bin/localedef/wide.c
++++ b/usr.bin/localedef/wide.c
+@@ -34,6 +34,7 @@
+  * to the wide character forms used internally by libc.  Unfortunately,
+  * this approach means that we need a method for each and every encoding.
+  */
++#include <stdint.h>
+ #include <sys/cdefs.h>
+ #include <ctype.h>
+ #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/makefs-rdev.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/makefs-rdev.patch
new file mode 100644
index 000000000000..5d89942c2aae
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/makefs-rdev.patch
@@ -0,0 +1,30 @@
+The freebsd makefs code is imported directly from netbsd, with minor changes.
+One of these changes is commenting out a piece of code we need in order to
+cross-build filesystem images for openbsd with nix: the ability to copy device
+node information from an mtree. This is especially important in nix because the
+only other way to generate device nodes is to have them be resident on the
+build system's filesystem, which is not possible without root, and openbsd does
+not have a devfs and requires that all device nodes are simply present on the
+root filesystem in order to boot.
+
+Uncomment it.
+
+diff --git a/usr.sbin/makefs/walk.c b/usr.sbin/makefs/walk.c
+index 56e2d19c6f00..c3bf8faac2aa 100644
+--- a/usr.sbin/makefs/walk.c
++++ b/usr.sbin/makefs/walk.c
+@@ -540,12 +540,12 @@ apply_specentry(const char *dir, NODE *specnode, fsnode *dirnode)
+ 		dirnode->inode->st.st_flags = specnode->st_flags;
+ 	}
+ #endif
+-/*	if (specnode->flags & F_DEV) {
++	if (specnode->flags & F_DEV) {
+ 		ASEPRINT("rdev", "%#llx",
+ 		    (unsigned long long)dirnode->inode->st.st_rdev,
+ 		    (unsigned long long)specnode->st_rdev);
+ 		dirnode->inode->st.st_rdev = specnode->st_rdev;
+-	}*/
++	}
+ #undef ASEPRINT
+ 
+ 	dirnode->flags |= FSNODE_F_HASSPEC;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/mk.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/mk.patch
new file mode 100644
index 000000000000..51f772ded2ee
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/mk.patch
@@ -0,0 +1,154 @@
+diff --git a/share/mk/bsd.incs.mk b/share/mk/bsd.incs.mk
+index df4cf4641141..a87c7f9db03a 100644
+--- a/share/mk/bsd.incs.mk
++++ b/share/mk/bsd.incs.mk
+@@ -63,8 +63,8 @@ stage_includes: stage_as.${header:T}
+ 
+ installincludes: _${group}INS_${header:T}
+ _${group}INS_${header:T}: ${header}
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -C -o ${${group}OWN_${.ALLSRC:T}} \
+-	    -g ${${group}GRP_${.ALLSRC:T}} -m ${${group}MODE_${.ALLSRC:T}} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -C \
++	    -m ${${group}MODE_${.ALLSRC:T}} \
+ 	    ${.ALLSRC} \
+ 	    ${DESTDIR}${${group}DIR_${.ALLSRC:T}}/${${group}NAME_${.ALLSRC:T}}
+ .else
+@@ -78,10 +78,10 @@ stage_includes: stage_files.${group}
+ installincludes: _${group}INS
+ _${group}INS: ${_${group}INCS}
+ .if defined(${group}NAME)
+-	${INSTALL} ${${group}TAG_ARGS} -C -o ${${group}OWN} -g ${${group}GRP} -m ${${group}MODE} \
++	${INSTALL} ${${group}TAG_ARGS} -C -m ${${group}MODE} \
+ 	    ${.ALLSRC} ${DESTDIR}${${group}DIR}/${${group}NAME}
+ .else
+-	${INSTALL} ${${group}TAG_ARGS} -C -o ${${group}OWN} -g ${${group}GRP} -m ${${group}MODE} \
++	${INSTALL} ${${group}TAG_ARGS} -C -m ${${group}MODE} \
+ 	    ${.ALLSRC} ${DESTDIR}${${group}DIR}/
+ .endif
+ .endif # !empty(_${group}INCS)
+diff --git a/share/mk/bsd.lib.mk b/share/mk/bsd.lib.mk
+index 5f328d5378ca..264bbcc84ffb 100644
+--- a/share/mk/bsd.lib.mk
++++ b/share/mk/bsd.lib.mk
+@@ -242,7 +242,7 @@ PO_FLAG=-pg
+ _LIBDIR:=${LIBDIR}
+ _SHLIBDIR:=${SHLIBDIR}
+ 
+-.if defined(SHLIB_NAME)
++.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
+ .if ${MK_DEBUG_FILES} != "no"
+ SHLIB_NAME_FULL=${SHLIB_NAME}.full
+ # Use ${DEBUGDIR} for base system debug files, else .debug subdirectory
+@@ -277,7 +277,7 @@ LDFLAGS+=	-Wl,--undefined-version
+ .endif
+ .endif
+ 
+-.if defined(LIB) && !empty(LIB) || defined(SHLIB_NAME)
++.if defined(LIB) && !empty(LIB) || (defined(SHLIB_NAME) && !empty(SHLIB_NAME))
+ OBJS+=		${SRCS:N*.h:${OBJS_SRCS_FILTER:ts:}:S/$/.o/}
+ BCOBJS+=	${SRCS:N*.[hsS]:N*.asm:${OBJS_SRCS_FILTER:ts:}:S/$/.bco/g}
+ LLOBJS+=	${SRCS:N*.[hsS]:N*.asm:${OBJS_SRCS_FILTER:ts:}:S/$/.llo/g}
+@@ -320,14 +320,14 @@ lib${LIB_PRIVATE}${LIB}.ll: ${LLOBJS}
+ CLEANFILES+=	lib${LIB_PRIVATE}${LIB}.bc lib${LIB_PRIVATE}${LIB}.ll
+ .endif
+ 
+-.if defined(SHLIB_NAME) || \
++.if (defined(SHLIB_NAME) && !empty(SHLIB_NAME)) || \
+     defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
+ SOBJS+=		${OBJS:.o=.pico}
+ DEPENDOBJS+=	${SOBJS}
+ CLEANFILES+=	${SOBJS}
+ .endif
+ 
+-.if defined(SHLIB_NAME)
++.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
+ _LIBS+=		${SHLIB_NAME}
+ 
+ SOLINKOPTS+=	-shared -Wl,-x
+@@ -435,7 +435,7 @@ all: all-man
+ CLEANFILES+=	${_LIBS}
+ 
+ _EXTRADEPEND:
+-.if !defined(NO_EXTRADEPEND) && defined(SHLIB_NAME)
++.if !defined(NO_EXTRADEPEND) && defined(SHLIB_NAME) && !empty(SHLIB_NAME)
+ .if defined(DPADD) && !empty(DPADD)
+ 	echo ${SHLIB_NAME_FULL}: ${DPADD} >> ${DEPENDFILE}
+ .endif
+@@ -482,7 +482,7 @@ _SHLINSTALLFLAGS:=	${_SHLINSTALLFLAGS${ie}}
+ installpcfiles: installpcfiles-${pcfile}
+ 
+ installpcfiles-${pcfile}: ${pcfile}
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} \
+ 	    ${.ALLSRC} ${DESTDIR}${LIBDATADIR}/pkgconfig/
+ .endfor
+@@ -494,28 +494,28 @@ realinstall: _libinstall installpcfiles
+ .ORDER: beforeinstall _libinstall
+ _libinstall:
+ .if defined(LIB) && !empty(LIB) && ${MK_INSTALLLIB} != "no"
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} lib${LIB_PRIVATE}${LIB}${_STATICLIB_SUFFIX}.a ${DESTDIR}${_LIBDIR}/
+ .if ${MK_PROFILE} != "no"
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} lib${LIB_PRIVATE}${LIB}_p.a ${DESTDIR}${_LIBDIR}/
+ .endif
+ .endif
+-.if defined(SHLIB_NAME)
+-	${INSTALL} ${TAG_ARGS} ${STRIP} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++.if defined(SHLIB_NAME) && !empty(SHLIB_NAME)
++	${INSTALL} ${TAG_ARGS} ${STRIP} -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} ${_SHLINSTALLFLAGS} \
+ 	    ${SHLIB_NAME} ${DESTDIR}${_SHLIBDIR}/
+ .if ${MK_DEBUG_FILES} != "no"
+ .if defined(DEBUGMKDIR)
+ 	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -d ${DESTDIR}${DEBUGFILEDIR}/
+ .endif
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -o ${LIBOWN} -g ${LIBGRP} -m ${DEBUGMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dbg} -m ${DEBUGMODE} \
+ 	    ${_INSTALLFLAGS} \
+ 	    ${SHLIB_NAME}.debug ${DESTDIR}${DEBUGFILEDIR}/
+ .endif
+ .if defined(SHLIB_LINK)
+ .if commands(${SHLIB_LINK:R}.ld)
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -S -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -S -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} ${SHLIB_LINK:R}.ld \
+ 	    ${DESTDIR}${_LIBDIR}/${SHLIB_LINK}
+ .for _SHLIB_LINK_LINK in ${SHLIB_LDSCRIPT_LINKS}
+@@ -548,7 +548,7 @@ _libinstall:
+ .endif # SHLIB_LINK
+ .endif # SHIB_NAME
+ .if defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
+-	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -o ${LIBOWN} -g ${LIBGRP} -m ${LIBMODE} \
++	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},dev} -m ${LIBMODE} \
+ 	    ${_INSTALLFLAGS} lib${LIB}_pic.a ${DESTDIR}${_LIBDIR}/
+ .endif
+ .endif # !defined(INTERNALLIB)
+@@ -588,7 +588,7 @@ OBJS_DEPEND_GUESS+= ${SRCS:M*.h}
+ OBJS_DEPEND_GUESS.${_S:${OBJS_SRCS_FILTER:ts:}}.po+=	${_S}
+ .endfor
+ .endif
+-.if defined(SHLIB_NAME) || \
++.if (defined(SHLIB_NAME) && !empty(SHLIB_NAME)) || \
+     defined(INSTALL_PIC_ARCHIVE) && defined(LIB) && !empty(LIB)
+ .for _S in ${SRCS:N*.[hly]}
+ OBJS_DEPEND_GUESS.${_S:${OBJS_SRCS_FILTER:ts:}}.pico+=	${_S}
+diff --git a/share/mk/bsd.man.mk b/share/mk/bsd.man.mk
+index 04316c46b705..9ad3c8ce70e7 100644
+--- a/share/mk/bsd.man.mk
++++ b/share/mk/bsd.man.mk
+@@ -50,9 +50,9 @@
+ .endif
+ 
+ .if ${MK_MANSPLITPKG} == "no"
+-MINSTALL?=	${INSTALL} ${TAG_ARGS} -o ${MANOWN} -g ${MANGRP} -m ${MANMODE}
++MINSTALL?=	${INSTALL} ${TAG_ARGS} -m ${MANMODE}
+ .else
+-MINSTALL?=	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},man} -o ${MANOWN} -g ${MANGRP} -m ${MANMODE}
++MINSTALL?=	${INSTALL} ${TAG_ARGS:D${TAG_ARGS},man} -m ${MANMODE}
+ .endif
+ 
+ CATDIR=		${MANDIR:H:S/$/\/cat/}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/mkimg-openbsd.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/mkimg-openbsd.patch
new file mode 100644
index 000000000000..02f1c904cd88
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/mkimg-openbsd.patch
@@ -0,0 +1,44 @@
+diff --git a/usr.bin/mkimg/gpt.c b/usr.bin/mkimg/gpt.c
+index ed3f008c394f..b4fb98682a4c 100644
+--- a/usr.bin/mkimg/gpt.c
++++ b/usr.bin/mkimg/gpt.c
+@@ -50,6 +50,7 @@ static mkimg_uuid_t gpt_uuid_freebsd_zfs = GPT_ENT_TYPE_FREEBSD_ZFS;
+ static mkimg_uuid_t gpt_uuid_mbr = GPT_ENT_TYPE_MBR;
+ static mkimg_uuid_t gpt_uuid_ms_basic_data = GPT_ENT_TYPE_MS_BASIC_DATA;
+ static mkimg_uuid_t gpt_uuid_prep_boot = GPT_ENT_TYPE_PREP_BOOT;
++static mkimg_uuid_t gpt_uuid_openbsd_ufs = GPT_ENT_TYPE_OPENBSD_DATA;
+ 
+ static struct mkimg_alias gpt_aliases[] = {
+     {	ALIAS_EFI, ALIAS_PTR2TYPE(&gpt_uuid_efi) },
+@@ -63,6 +64,7 @@ static struct mkimg_alias gpt_aliases[] = {
+     {	ALIAS_MBR, ALIAS_PTR2TYPE(&gpt_uuid_mbr) },
+     {	ALIAS_NTFS, ALIAS_PTR2TYPE(&gpt_uuid_ms_basic_data) },
+     {	ALIAS_PPCBOOT, ALIAS_PTR2TYPE(&gpt_uuid_prep_boot) },
++    {	ALIAS_OPENBSD_UFS, ALIAS_PTR2TYPE(&gpt_uuid_openbsd_ufs) },
+     {	ALIAS_NONE, 0 }		/* Keep last! */
+ };
+ 
+diff --git a/usr.bin/mkimg/scheme.c b/usr.bin/mkimg/scheme.c
+index 85ed94013e8d..00a3432c5328 100644
+--- a/usr.bin/mkimg/scheme.c
++++ b/usr.bin/mkimg/scheme.c
+@@ -56,6 +56,7 @@ static struct {
+ 	{ "mbr", ALIAS_MBR },
+ 	{ "ntfs", ALIAS_NTFS },
+ 	{ "prepboot", ALIAS_PPCBOOT },
++	{ "openbsd-ufs", ALIAS_OPENBSD_UFS },
+ 	{ NULL, ALIAS_NONE }		/* Keep last! */
+ };
+ 
+diff --git a/usr.bin/mkimg/scheme.h b/usr.bin/mkimg/scheme.h
+index 52614255595f..0c44f8653af2 100644
+--- a/usr.bin/mkimg/scheme.h
++++ b/usr.bin/mkimg/scheme.h
+@@ -45,6 +45,7 @@ enum alias {
+ 	ALIAS_MBR,
+ 	ALIAS_NTFS,
+ 	ALIAS_PPCBOOT,
++	ALIAS_OPENBSD_UFS,
+ 	/* end */
+ 	ALIAS_COUNT		/* Keep last! */
+ };
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/mount-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/mount-use-path.patch
new file mode 100644
index 000000000000..614c327dda69
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/mount-use-path.patch
@@ -0,0 +1,18 @@
+diff --git a/sbin/mount/mount.c b/sbin/mount/mount.c
+index 2fcc94e40818..7de6da1bb20e 100644
+--- a/sbin/mount/mount.c
++++ b/sbin/mount/mount.c
+@@ -155,12 +155,9 @@ exec_mountprog(const char *name, const char *execname, char *const argv[])
+ 		EXIT(1);
+ 	case 0:					/* Child. */
+ 		/* Go find an executable. */
+-		execvP(execname, _PATH_SYSPATH, argv);
++		execvp(execname, argv);
+ 		if (errno == ENOENT) {
+ 			xo_warn("exec %s not found", execname);
+-			if (execname[0] != '/') {
+-				xo_warnx("in path: %s", _PATH_SYSPATH);
+-			}
+ 		}
+ 		EXIT(1);
+ 	default:				/* Parent. */
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/mtree-Makefile.patch
new file mode 100644
index 000000000000..2a6e560d1d28
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/mtree-Makefile.patch
@@ -0,0 +1,13 @@
+--- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
++++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
+@@ -10,8 +10,8 @@
+ SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
+        verify.c getid.c pack_dev.c only.c
+ .if (${HOSTPROG:U} == "")
+-DPADD+= ${LIBUTIL}
+-LDADD+= -lutil
++LIBADD+= ${LIBUTIL}
++#LIBADD+= -lutil
+ .endif
+
+ CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/no-perms-BSD.include.dist.patch
new file mode 100644
index 000000000000..985617ee0f45
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/no-perms-BSD.include.dist.patch
@@ -0,0 +1,11 @@
+--- a/etc/mtree/BSD.include.dist
++++ b/etc/mtree/BSD.include.dist
+@@ -3,7 +3,7 @@
+ # Please see the file src/etc/mtree/README before making changes to this file.
+ #
+ 
+-/set type=dir uname=root gname=wheel mode=0755
++/set type=dir
+ .
+     arpa
+     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/rc-user.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/rc-user.patch
new file mode 100644
index 000000000000..27e8f9a13f21
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/rc-user.patch
@@ -0,0 +1,17 @@
+diff --git a/libexec/rc/rc b/libexec/rc/rc
+index 0ea61a4b2c0a..d9bfb228224c 100644
+--- a/libexec/rc/rc
++++ b/libexec/rc/rc
+@@ -87,6 +87,12 @@ if ! [ -e ${firstboot_sentinel} ]; then
+ 	skip_firstboot="-s firstboot"
+ fi
+ 
++if [ -z "$USER_LOGIN" ]; then
++        skip="$skip -s user"
++else
++        skip="$skip -k user"
++fi
++
+ # Do a first pass to get everything up to $early_late_divider so that
+ # we can do a second pass that includes $local_startup directories
+ #
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-elf-symlink.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-elf-symlink.patch
new file mode 100644
index 000000000000..d23cc82db932
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-elf-symlink.patch
@@ -0,0 +1,13 @@
+diff --git a/libexec/rtld-elf/Makefile b/libexec/rtld-elf/Makefile
+index 0dbd2b8aa935..241d7a78e208 100644
+--- a/libexec/rtld-elf/Makefile
++++ b/libexec/rtld-elf/Makefile
+@@ -54,7 +54,7 @@ NO_WCAST_ALIGN=	yes
+ INSTALLFLAGS=	-C -b
+ PRECIOUSPROG=
+ BINDIR=		/libexec
+-SYMLINKS=	../..${BINDIR}/${PROG} ${LIBEXECDIR}/${PROG}
++SYMLINKS=	${BINDIR}/${PROG} ${LIBEXECDIR}/${PROG}
+ MLINKS?=	rtld.1 ld-elf.so.1.1 \
+ 		rtld.1 ld.so.1
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..45f0d0c51eec
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/rtld-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/libexec/rtld-elf/Makefile
++++ b/libexec/rtld-elf/Makefile
+@@ -86,7 +86,6 @@ 
+ 
+ # Some of the required math functions (div & mod) are implemented in
+ # libcompiler_rt on some architectures.
+-LIBADD+=	compiler_rt
+ 
+ .include <bsd.prog.mk>
+ ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-gnu-date.patch
new file mode 100644
index 000000000000..2356446baf85
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-gnu-date.patch
@@ -0,0 +1,13 @@
+diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
+index c594724d814..d5287c7b992 100644
+--- a/sys/conf/newvers.sh
++++ b/sys/conf/newvers.sh
+@@ -177,7 +177,7 @@ u=${USER:-root}
+ d=$(pwd)
+ h=${HOSTNAME:-$(hostname)}
+ if [ -n "$SOURCE_DATE_EPOCH" ]; then
+-	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
++	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
+ 		echo "Invalid SOURCE_DATE_EPOCH" >&2
+ 		exit 1
+ 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-no-explicit-intrinsics-dep.patch
new file mode 100644
index 000000000000..5cf926d4519b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/sys-no-explicit-intrinsics-dep.patch
@@ -0,0 +1,42 @@
+--- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
++++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
+@@ -1,6 +1,5 @@
+ 
+ .PATH: ${SRCTOP}/sys/crypto/aesni
+-.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD=	aesni
+ SRCS=	aesni.c
+@@ -39,8 +38,8 @@
+ aesni_ghash.o: aesni.h
+ aesni_wrap.o: aesni.h
+ aesni_ccm.o: aesni.h
+-intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
+-intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
++intel_sha1.o: sha_sse.h
++intel_sha256.o: sha_sse.h
+ 
+ .include <bsd.kmod.mk>
+ 
+diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
+index e4b3fb9f126..5bfd9c2ae02 100644
+--- a/sys/modules/blake2/Makefile
++++ b/sys/modules/blake2/Makefile
+@@ -3,7 +3,6 @@
+ .PATH:	${SRCTOP}/sys/contrib/libb2
+ .PATH:	${SRCTOP}/sys/crypto/blake2
+ .PATH:	${SRCTOP}/sys/opencrypto
+-.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD	= blake2
+ 
+@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
+ 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
+ 	${CTFCONVERT_CMD}
+ 
+-${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
+-    x86intrin.h ${SRCS:M*.h}
++${src:S/.c/.o/}: ${SRCS:M*.h}
+ .endfor
+ 
+ # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/tinfo-host-cc.patch
new file mode 100644
index 000000000000..6446322a8a0a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/tinfo-host-cc.patch
@@ -0,0 +1,15 @@
+--- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
++++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
+@@ -282,10 +282,10 @@
+ build-tools: make_hash make_keys
+ 
+ make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
+ 
+ make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
+ 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
+ .endif
+ .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libspl.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libspl.nix
index 963c49ea1952..f8b4859a68eb 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libspl.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libspl.nix
@@ -15,6 +15,8 @@ mkDerivation {
     export MAKEOBJDIRPREFIX=$TMP/obj
   '';
 
+  alwaysKeepStatic = true;
+
   meta = with lib; {
     platform = platforms.freebsd;
     license = licenses.cddl;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/source.nix b/pkgs/os-specific/bsd/freebsd/pkgs/source.nix
index c14d26559047..9e1c4032ad61 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/source.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/source.nix
@@ -7,4 +7,10 @@ fetchFromGitHub {
   owner = "freebsd";
   repo = "freebsd-src";
   inherit (sourceData) rev hash;
+
+  # The GitHub export excludes some files in the git source
+  # that were marked `export-ignore`.
+  # A normal git checkout will keep those files,
+  # matching the update script
+  forceFetchGit = true;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/uudecode.nix b/pkgs/os-specific/bsd/freebsd/pkgs/uudecode.nix
deleted file mode 100644
index 7e2341913dc0..000000000000
--- a/pkgs/os-specific/bsd/freebsd/pkgs/uudecode.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation {
-  path = "usr.bin/uudecode";
-  MK_TESTS = "no";
-}
diff --git a/pkgs/os-specific/bsd/freebsd/versions.json b/pkgs/os-specific/bsd/freebsd/versions.json
index 198b99957864..e8c3c7ec80c5 100644
--- a/pkgs/os-specific/bsd/freebsd/versions.json
+++ b/pkgs/os-specific/bsd/freebsd/versions.json
@@ -1,15 +1,15 @@
 {
   "main": {
-    "hash": "sha256-jQpuNjo7n5b4yXGgXR9ggTkrb4r4pFPXdunBipetw+c=",
+    "hash": "sha256-xsgY5Ex/B5ngOTa5OZRauSaSYvET5lWI7veJRrSq1oY=",
     "ref": "main",
     "refType": "branch",
-    "rev": "82283cad12a417abfb1469d899b2d7cfb1d38f77",
+    "rev": "c5773d366ecc5271b9bd6e5506c00fb3520f19ae",
     "supported": false,
     "version": {
       "branch": "CURRENT",
       "major": 15,
       "minor": 0,
-      "reldate": "1500021",
+      "reldate": "1500035",
       "release": "15.0-CURRENT",
       "revision": "15.0",
       "type": "FreeBSD",
@@ -88,6 +88,42 @@
       "version": "FreeBSD 13.3-RELEASE"
     }
   },
+  "release/13.4.0": {
+    "hash": "sha256-ztmoDr8Y4ZpMBT7E1hen5hf3H7na/cydvpjNmuUDmjs=",
+    "ref": "release/13.4.0",
+    "refType": "tag",
+    "rev": "58066db597befb899b2fe59031b2a32fb9183f0f",
+    "supported": false,
+    "version": {
+      "branch": "RELEASE",
+      "major": 13,
+      "minor": 4,
+      "patch": 0,
+      "reldate": "1304000",
+      "release": "13.4-RELEASE",
+      "revision": "13.4",
+      "type": "FreeBSD",
+      "version": "FreeBSD 13.4-RELEASE"
+    }
+  },
+  "release/13.5.0": {
+    "hash": "sha256-53q7qR3ij5v3QAHx6Wa84F3yRSwFrBaey0NxVcNLMEk=",
+    "ref": "release/13.5.0",
+    "refType": "tag",
+    "rev": "882b9f3f2218b50fc1d2d31ee71b7765c7f09f85",
+    "supported": false,
+    "version": {
+      "branch": "RELEASE",
+      "major": 13,
+      "minor": 5,
+      "patch": 0,
+      "reldate": "1305000",
+      "release": "13.5-RELEASE",
+      "revision": "13.5",
+      "type": "FreeBSD",
+      "version": "FreeBSD 13.5-RELEASE"
+    }
+  },
   "release/14.0.0": {
     "hash": "sha256-eBKwCYcOG9Lg7gBA2gZqxQFO/3uMMrcQGtgqi8se6zA=",
     "ref": "release/14.0.0",
@@ -124,6 +160,24 @@
       "version": "FreeBSD 14.1-RELEASE"
     }
   },
+  "release/14.2.0": {
+    "hash": "sha256-qZkeuUZbuPOvXZBgP5x6Hii1YN7XdDJzwZeYacIR5BI=",
+    "ref": "release/14.2.0",
+    "refType": "tag",
+    "rev": "c8918d6c7412fce87922e9bd7e4f5c7d7ca96eb7",
+    "supported": false,
+    "version": {
+      "branch": "RELEASE",
+      "major": 14,
+      "minor": 2,
+      "patch": 0,
+      "reldate": "1402000",
+      "release": "14.2-RELEASE",
+      "revision": "14.2",
+      "type": "FreeBSD",
+      "version": "FreeBSD 14.2-RELEASE"
+    }
+  },
   "releng/13.0": {
     "hash": "sha256-7PrqTb2o21IQgQ2N+zjavlzX/ju60Rw+MXjMRICmQi0=",
     "ref": "releng/13.0",
@@ -179,91 +233,144 @@
     }
   },
   "releng/13.3": {
-    "hash": "sha256-jvXIrlNmaGe4gyYCK/3wjm9JWBQOU0sD1LPxWykNddI=",
+    "hash": "sha256-mVEt1wGvQ2xFRsEzVf+GDfroF8sxUAVooIr0yU/80Yg=",
     "ref": "releng/13.3",
     "refType": "branch",
-    "rev": "deb948cd8dc2efb341ce96e1b7a56c9fbc662ba1",
-    "supported": true,
+    "rev": "72aa3d55e9ff8634edf8a28162470969133ea7ca",
+    "supported": false,
     "version": {
-      "branch": "RELEASE-p4",
+      "branch": "RELEASE-p8",
       "major": 13,
       "minor": 3,
-      "patch": "4",
+      "patch": "8",
       "reldate": "1303001",
-      "release": "13.3-RELEASE-p4",
+      "release": "13.3-RELEASE-p8",
       "revision": "13.3",
       "type": "FreeBSD",
-      "version": "FreeBSD 13.3-RELEASE-p4"
+      "version": "FreeBSD 13.3-RELEASE-p8"
+    }
+  },
+  "releng/13.4": {
+    "hash": "sha256-y61CplXIRVDkGRtbH2TX9AKr0kiaNaqAT/+fXdkvy6g=",
+    "ref": "releng/13.4",
+    "refType": "branch",
+    "rev": "27f132c05c39138b375591d2bf9f73f680997de3",
+    "supported": true,
+    "version": {
+      "branch": "RELEASE-p4",
+      "major": 13,
+      "minor": 4,
+      "patch": "4",
+      "reldate": "1304000",
+      "release": "13.4-RELEASE-p4",
+      "revision": "13.4",
+      "type": "FreeBSD",
+      "version": "FreeBSD 13.4-RELEASE-p4"
+    }
+  },
+  "releng/13.5": {
+    "hash": "sha256-53q7qR3ij5v3QAHx6Wa84F3yRSwFrBaey0NxVcNLMEk=",
+    "ref": "releng/13.5",
+    "refType": "branch",
+    "rev": "882b9f3f2218b50fc1d2d31ee71b7765c7f09f85",
+    "supported": true,
+    "version": {
+      "branch": "RELEASE",
+      "major": 13,
+      "minor": 5,
+      "reldate": "1305000",
+      "release": "13.5-RELEASE",
+      "revision": "13.5",
+      "type": "FreeBSD",
+      "version": "FreeBSD 13.5-RELEASE"
     }
   },
   "releng/14.0": {
-    "hash": "sha256-kQ3r/bnBiOZ6kpnouFLKWdpSiJe3FGWJ/XA6VRNFzEc=",
+    "hash": "sha256-7FjXduO4JCAnrYCR34J7a6WjDQaT/MWufPnUKT9IBr0=",
     "ref": "releng/14.0",
     "refType": "branch",
-    "rev": "5e23806790ef4825ac09b458d3df941748599fbb",
-    "supported": true,
+    "rev": "f10e328cb1921d2f5f0253565f38e0daa667db69",
+    "supported": false,
     "version": {
-      "branch": "RELEASE-p8",
+      "branch": "RELEASE-p11",
       "major": 14,
       "minor": 0,
-      "patch": "8",
+      "patch": "11",
       "reldate": "1400097",
-      "release": "14.0-RELEASE-p8",
+      "release": "14.0-RELEASE-p11",
       "revision": "14.0",
       "type": "FreeBSD",
-      "version": "FreeBSD 14.0-RELEASE-p8"
+      "version": "FreeBSD 14.0-RELEASE-p11"
     }
   },
   "releng/14.1": {
-    "hash": "sha256-rURDGcnMzUhz2I873d5ro+wGY+i8IOmiPJ5T+w4TcPA=",
+    "hash": "sha256-GOLMbuRAdIFB4fQxyrFokhU1/kmDfw7S2zvt8BVTQeM=",
     "ref": "releng/14.1",
     "refType": "branch",
-    "rev": "dcdea9e8623e83e3aef15fff0d6ead05382ad138",
+    "rev": "f389e68ca980b7e053a34d9eddde89b4c2a1ee6c",
     "supported": true,
     "version": {
-      "branch": "RELEASE-p2",
+      "branch": "RELEASE-p8",
       "major": 14,
       "minor": 1,
-      "patch": "2",
+      "patch": "8",
       "reldate": "1401000",
-      "release": "14.1-RELEASE-p2",
+      "release": "14.1-RELEASE-p8",
       "revision": "14.1",
       "type": "FreeBSD",
-      "version": "FreeBSD 14.1-RELEASE-p2"
+      "version": "FreeBSD 14.1-RELEASE-p8"
+    }
+  },
+  "releng/14.2": {
+    "hash": "sha256-XP8BFnXvziaC9wOJj8q31UZXFqCUE7WQ5FdJHEZWGbg=",
+    "ref": "releng/14.2",
+    "refType": "branch",
+    "rev": "ac2cbb46b5f1efa7f7b5d4eb15631337329ec5b2",
+    "supported": true,
+    "version": {
+      "branch": "RELEASE-p2",
+      "major": 14,
+      "minor": 2,
+      "patch": "2",
+      "reldate": "1402000",
+      "release": "14.2-RELEASE-p2",
+      "revision": "14.2",
+      "type": "FreeBSD",
+      "version": "FreeBSD 14.2-RELEASE-p2"
     }
   },
   "stable/13": {
-    "hash": "sha256-kbz6dpkCVYrTcPNJtKvX0TVQ4qULaOJ/WzCeQ4MYrFU=",
+    "hash": "sha256-J9SJKeR6Den3Sep2o4r0cqIDd2V5gbY0Ow9eP69Ny0o=",
     "ref": "stable/13",
     "refType": "branch",
-    "rev": "8d87e47b8d1093a264ca954620b9e58b81fb9b34",
+    "rev": "a8431b47adae8f8b731206dc38d82b2245ad245e",
     "supported": true,
     "version": {
-      "branch": "PRERELEASE",
+      "branch": "STABLE",
       "major": 13,
-      "minor": 4,
-      "reldate": "1303503",
-      "release": "13.4-PRERELEASE",
-      "revision": "13.4",
+      "minor": 5,
+      "reldate": "1305500",
+      "release": "13.5-STABLE",
+      "revision": "13.5",
       "type": "FreeBSD",
-      "version": "FreeBSD 13.4-PRERELEASE"
+      "version": "FreeBSD 13.5-STABLE"
     }
   },
   "stable/14": {
-    "hash": "sha256-ImSKU2m2Ecss1A4uTGvh0Z4ZyhN2jem0If9jlan9tM0=",
+    "hash": "sha256-tleB6J5Cg1SIN2LCfvV3Cfp4Lxx65UHmiILpin6UYGY=",
     "ref": "stable/14",
     "refType": "branch",
-    "rev": "2c75d993783ca4b0d1bf8dcdf424643781326e4b",
+    "rev": "6e510d8fbaf8d91da235fe28250cd48124edda9f",
     "supported": true,
     "version": {
       "branch": "STABLE",
       "major": 14,
-      "minor": 1,
-      "reldate": "1401501",
-      "release": "14.1-STABLE",
-      "revision": "14.1",
+      "minor": 2,
+      "reldate": "1402504",
+      "release": "14.2-STABLE",
+      "revision": "14.2",
       "type": "FreeBSD",
-      "version": "FreeBSD 14.1-STABLE"
+      "version": "FreeBSD 14.2-STABLE"
     }
   }
 }
