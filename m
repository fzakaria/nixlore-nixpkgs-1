From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Sun, 26 Jan 2025 10:28:19 +0000
Message-ID: <373685.c2614315650@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2614315650
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build ATF today. I think the issue is that the toolchain detection is pretty broken now. BTW I'm cross building right now, so issues might be different for native build/bin_fmt emulated build.

Here are the hacks I have applied so far just to investigate the build failure:
```
From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: ZHANG Yuntian <yt@radxa.com>
Date: Sun, 26 Jan 2025 17:53:39 +0800
Subject: [PATCH] HACK: build assembly with cc

Signed-off-by: ZHANG Yuntian <yt@radxa.com>
---
 make_helpers/build_macros.mk | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/make_helpers/build_macros.mk b/make_helpers/build_macros.mk
index d454efd90..fcd6bcb1d 100644
--- a/make_helpers/build_macros.mk
+++ b/make_helpers/build_macros.mk
@@ -313,8 +313,8 @@ $(eval OBJ := $(1)/$(patsubst %.S,%.o,$(notdir $(2))))
 $(eval DEP := $(patsubst %.o,%.d,$(OBJ)))
 
 $(OBJ): $(2) $(filter-out %.d,$(MAKEFILE_LIST)) | $$$$(@D)/
-	$$(s)echo "  AS      $$<"
-	$$(q)$($(ARCH)-as) -x assembler-with-cpp $$(TF_CFLAGS_$(ARCH)) $$(ASFLAGS) $(MAKE_DEP) -c $$< -o $$@
+	$$(s)echo "  CC      $$<"
+	$$(q)$($(ARCH)-cc) -x assembler-with-cpp $$(TF_CFLAGS_$(ARCH)) $$(ASFLAGS) $(MAKE_DEP) -c $$< -o $$@
 
 -include $(DEP)
 
@@ -361,8 +361,8 @@ $(eval BL_CPPFLAGS := $($(4)_CPPFLAGS) $(addprefix -D,$(BL_DEFINES)) $(addprefix
 $(eval BL_ASFLAGS := $($(4)_ASFLAGS) $(PLAT_BL_COMMON_ASFLAGS))
 
 $(OBJ): $(2) $(filter-out %.d,$(MAKEFILE_LIST)) | $$$$(@D)/
-	$$(s)echo "  AS      $$<"
-	$$(q)$($(ARCH)-as) -x assembler-with-cpp $$(TF_CFLAGS_$(ARCH)) $$(ASFLAGS) $(BL_CPPFLAGS) $(BL_ASFLAGS) $(MAKE_DEP) -c $$< -o $$@
+	$$(s)echo "  CC      $$<"
+	$$(q)$($(ARCH)-cc) -x assembler-with-cpp $$(TF_CFLAGS_$(ARCH)) $$(ASFLAGS) $(BL_CPPFLAGS) $(BL_ASFLAGS) $(MAKE_DEP) -c $$< -o $$@
 
 -include $(DEP)
 
@@ -548,11 +548,11 @@ endif
 
 $(DUMP): $(ELF) | $$$$(@D)/
 	$$(s)echo "  OD      $$@"
-	$$(q)$($(ARCH)-od) -dx $$< > $$@
+	$$(q)aarch64-unknown-linux-gnu-$($(ARCH)-od) -dx $$< > $$@
 
 $(BIN): $(ELF) | $$$$(@D)/
 	$$(s)echo "  BIN     $$@"
-	$$(q)$($(ARCH)-oc) -O binary $$< $$@
+	$$(q)aarch64-unknown-linux-gnu-$($(ARCH)-oc) -O binary $$< $$@
 	$(s)echo
 	$(s)echo "Built $$@ successfully"
 	$(s)echo
-- 
2.48.1

```
Observed issues:

1. `$(ARCH)-as` was not provided by `cc` but actual `as`, so it cannot handle the `cc` specific flags: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2592057920
2. `$(ARCH)-od` and `$(ARCH)-oc` are host `objdump` and `objcopy`, no `CROSS_COMPILE` prefix applied, so they can't handle ARM binaries
3. If `ENABLE_LTO` is 1 (for example for `armTrustedFirmwareAllwinner` which uses `sun50i_a64` ATF platform), then `ld` will faile with `plugin needed to handle lto object`
4. "LDFLAGS=-no-warn-rwx-segments" in `makeFlags` seems not working for RK3399 build, still getting `arm-none-eabi-ld: warning: /build/source/build/rk3399/release/m0/rk3399m0.elf has a LOAD segment with RWX permissions` (and `$(rk3399-m0-oc)` is also host `objcopy` so it actually failed here again)

A proper understanding of their build system is necessary.
