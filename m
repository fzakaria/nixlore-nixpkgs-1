From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refind: rename patch
Date: Mon, 10 Jun 2024 07:22:20 +0000
Message-ID: <318725.patch.cfbaeb018b86@nixpkgs.nixlore.dev>
In-Reply-To: <318725@nixpkgs.nixlore.dev>
References: <318725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318725/commits/cfbaeb018b865db23980807f0554e450b01496a9
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested in https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632296030
---
 .../refind/0002-preserve-dates.patch          | 67 +++++++++++++++++++
 pkgs/tools/bootloaders/refind/default.nix     |  2 +-
 .../bootloaders/refind/reproducible.patch     | 67 -------------------
 3 files changed, 68 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/tools/bootloaders/refind/0002-preserve-dates.patch
 delete mode 100644 pkgs/tools/bootloaders/refind/reproducible.patch

diff --git a/pkgs/tools/bootloaders/refind/0002-preserve-dates.patch b/pkgs/tools/bootloaders/refind/0002-preserve-dates.patch
new file mode 100644
index 000000000000..93a21f63e010
--- /dev/null
+++ b/pkgs/tools/bootloaders/refind/0002-preserve-dates.patch
@@ -0,0 +1,67 @@
+diff --git a/Makefile b/Makefile
+index 4d07160..4ae2a7d 100644
+--- a/Makefile
++++ b/Makefile
+@@ -150,9 +150,11 @@ edk2: build_edk2
+ 	cp $(EDK2_BUILDLOC)/refind.efi ./refind/refind_$(FILENAME_CODE).efi
+ 	cp $(EDK2_BUILDLOC)/gptsync.efi ./gptsync/gptsync_$(FILENAME_CODE).efi
+ ifneq ($(OMIT_SBAT), 1)
+-	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
++	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
++		--add-section .sbat=$(REFIND_SBAT_CSV) \
+ 		--adjust-section-vma .sbat+10000000 ./refind/refind_$(FILENAME_CODE).efi
+-	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
++	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
++		--add-section .sbat=$(REFIND_SBAT_CSV) \
+ 		--adjust-section-vma .sbat+10000000 ./gptsync/gptsync_$(FILENAME_CODE).efi
+ endif
+ 
+@@ -173,7 +175,8 @@ else
+ 	for BASENAME in $(EDK2_DRIVER_BASENAMES) ; do \
+ 		echo "Copying $$BASENAME""_$(FILENAME_CODE).efi" ; \
+ 		cp "$(EDK2_BUILDLOC)/$$BASENAME.efi" ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
+-		$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
++		$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
++		    --add-section .sbat=$(REFIND_SBAT_CSV) \
+ 		    --adjust-section-vma .sbat+10000000 ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
+ 	done
+ endif
+diff --git a/filesystems/Make.gnuefi b/filesystems/Make.gnuefi
+index 70e4ad6..2329659 100644
+--- a/filesystems/Make.gnuefi
++++ b/filesystems/Make.gnuefi
+@@ -38,7 +38,7 @@ $(TARGET): $(SHLIB_TARGET)
+ 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
+ 		   -j .reloc --strip-unneeded $(FORMAT_DRIVER) $< $@
+ ifneq ($(OMIT_SBAT), 1)
+-		   $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
++		   $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
+ 		   --adjust-section-vma .sbat+10000000 $@
+ endif
+ 	chmod a-x $(TARGET)
+diff --git a/gptsync/Make.gnuefi b/gptsync/Make.gnuefi
+index b6c0763..49aff13 100644
+--- a/gptsync/Make.gnuefi
++++ b/gptsync/Make.gnuefi
+@@ -35,7 +35,7 @@ $(TARGET): $(SHLIB_TARGET)
+ 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
+ 		   -j .reloc --strip-unneeded  $(FORMAT) $< $@
+ ifneq ($(OMIT_SBAT), 1)
+-	$(OBJCOPY) --add-section .sbat=../$(REFIND_SBAT_CSV) \
++	$(OBJCOPY) --preserve-dates --add-section .sbat=../$(REFIND_SBAT_CSV) \
+ 		   --adjust-section-vma .sbat+10000000 $@
+ endif
+ 	chmod a-x $(TARGET)
+diff --git a/refind/Makefile b/refind/Makefile
+index 73be8e5..880bd22 100644
+--- a/refind/Makefile
++++ b/refind/Makefile
+@@ -54,7 +54,7 @@ $(TARGET): $(SHLIB_TARGET)
+ 		   -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
+ 		   -j .reloc --strip-unneeded $(FORMAT) $< $@
+ ifneq ($(OMIT_SBAT), 1)
+-	    $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
++	    $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
+ 		       --adjust-section-vma .sbat+10000000 $@
+ endif
+ 	chmod a-x $(TARGET)
diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
index 41a65b5db5f5..0a8af657ff44 100644
--- a/pkgs/tools/bootloaders/refind/default.nix
+++ b/pkgs/tools/bootloaders/refind/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     ./0001-toolchain.patch
     # Avoid leaking the build timestamp
     # https://sourceforge.net/p/refind/code/merge-requests/53/
-    ./reproducible.patch
+    ./0002-preserve-dates.patch
   ];
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/tools/bootloaders/refind/reproducible.patch b/pkgs/tools/bootloaders/refind/reproducible.patch
deleted file mode 100644
index 93a21f63e010..000000000000
--- a/pkgs/tools/bootloaders/refind/reproducible.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 4d07160..4ae2a7d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -150,9 +150,11 @@ edk2: build_edk2
- 	cp $(EDK2_BUILDLOC)/refind.efi ./refind/refind_$(FILENAME_CODE).efi
- 	cp $(EDK2_BUILDLOC)/gptsync.efi ./gptsync/gptsync_$(FILENAME_CODE).efi
- ifneq ($(OMIT_SBAT), 1)
--	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		--add-section .sbat=$(REFIND_SBAT_CSV) \
- 		--adjust-section-vma .sbat+10000000 ./refind/refind_$(FILENAME_CODE).efi
--	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		--add-section .sbat=$(REFIND_SBAT_CSV) \
- 		--adjust-section-vma .sbat+10000000 ./gptsync/gptsync_$(FILENAME_CODE).efi
- endif
- 
-@@ -173,7 +175,8 @@ else
- 	for BASENAME in $(EDK2_DRIVER_BASENAMES) ; do \
- 		echo "Copying $$BASENAME""_$(FILENAME_CODE).efi" ; \
- 		cp "$(EDK2_BUILDLOC)/$$BASENAME.efi" ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
--		$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+		$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		    --add-section .sbat=$(REFIND_SBAT_CSV) \
- 		    --adjust-section-vma .sbat+10000000 ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
- 	done
- endif
-diff --git a/filesystems/Make.gnuefi b/filesystems/Make.gnuefi
-index 70e4ad6..2329659 100644
---- a/filesystems/Make.gnuefi
-+++ b/filesystems/Make.gnuefi
-@@ -38,7 +38,7 @@ $(TARGET): $(SHLIB_TARGET)
- 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded $(FORMAT_DRIVER) $< $@
- ifneq ($(OMIT_SBAT), 1)
--		   $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
-+		   $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
- 		   --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
-diff --git a/gptsync/Make.gnuefi b/gptsync/Make.gnuefi
-index b6c0763..49aff13 100644
---- a/gptsync/Make.gnuefi
-+++ b/gptsync/Make.gnuefi
-@@ -35,7 +35,7 @@ $(TARGET): $(SHLIB_TARGET)
- 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded  $(FORMAT) $< $@
- ifneq ($(OMIT_SBAT), 1)
--	$(OBJCOPY) --add-section .sbat=../$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --add-section .sbat=../$(REFIND_SBAT_CSV) \
- 		   --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
-diff --git a/refind/Makefile b/refind/Makefile
-index 73be8e5..880bd22 100644
---- a/refind/Makefile
-+++ b/refind/Makefile
-@@ -54,7 +54,7 @@ $(TARGET): $(SHLIB_TARGET)
- 		   -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded $(FORMAT) $< $@
- ifneq ($(OMIT_SBAT), 1)
--	    $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
-+	    $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
- 		       --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
