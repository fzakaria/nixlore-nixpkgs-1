From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mrustc.bootstrap: update dont-download-rustc.patch
Date: Sun, 19 Jan 2025 12:41:41 +0000
Message-ID: <375039.patch.b4d09c4faf25@nixpkgs.nixlore.dev>
In-Reply-To: <375039@nixpkgs.nixlore.dev>
References: <375039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375039/commits/b4d09c4faf255e0866003a1baa4e786bb4602cc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/0001-dont-download-rustc.patch    | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch b/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
index 7b92958af498..a595e5b1c8e5 100644
--- a/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
+++ b/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
@@ -1,14 +1,14 @@
 The $(RUSTC_SRC_DL) file already exists, but for some reason Make wants to rebuild
 this target when it has $(RUSTC_SRC_TARBALL) as a dependency.
 
---- a/minicargo.mk	2023-04-06 08:26:18.408817572 +0200
-+++ b/minicargo.mk	2023-04-06 08:27:11.553536996 +0200
-@@ -176,7 +176,7 @@
- 	@echo [CURL] $@
- 	@rm -f $@
- 	@curl -sS https://static.rust-lang.org/dist/$@ -o $@
--$(RUSTC_SRC_DL): $(RUSTC_SRC_TARBALL) rustc-$(RUSTC_VERSION)-src.patch
-+$(RUSTC_SRC_DL): rustc-$(RUSTC_VERSION)-src.patch
- 	tar -xf $(RUSTC_SRC_TARBALL)
- 	cd $(RUSTCSRC) && patch -p0 < ../rustc-$(RUSTC_VERSION)-src.patch;
- 	touch $(RUSTC_SRC_DL)
+--- a/minicargo.mk
++++ b/minicargo.mk
+@@ -220,7 +220,7 @@ $(RUSTC_SRC_DL): rustc-$(RUSTC_VERSION)-src/extracted rustc-$(RUSTC_VERSION)-src
+ # - libstd, libpanic_unwind, libtest and libgetopts
+ # - libproc_macro (mrustc)
+ ifeq ($(USE_MERGED_BUILD),1)
+-$(RUSTCSRC)mrustc-stdlib/Cargo.toml: $(RUSTC_SRC_DL) minicargo.mk
++$(RUSTCSRC)mrustc-stdlib/Cargo.toml: minicargo.mk
+ 	@mkdir -p $(dir $@)
+ 	@echo "#![no_core]" > $(dir $@)/lib.rs
+ 	@echo "[package]" > $@
