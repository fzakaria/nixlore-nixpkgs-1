From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellar-core: 19.14.0 -> 22.1.0
Date: Sun, 02 Mar 2025 00:25:06 +0000
Message-ID: <386263.patch.a3a652849844@nixpkgs.nixlore.dev>
In-Reply-To: <386263@nixpkgs.nixlore.dev>
References: <386263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386263/commits/a3a652849844e9790de9bcdb152226a4fbe6fec4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellar-core/Makefile.patch | 133 +++++++++
 pkgs/by-name/st/stellar-core/cargo.patch    | 304 ++++++++++++++++++++
 pkgs/by-name/st/stellar-core/package.nix    | 120 ++++++--
 3 files changed, 534 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/st/stellar-core/Makefile.patch
 create mode 100644 pkgs/by-name/st/stellar-core/cargo.patch

diff --git a/pkgs/by-name/st/stellar-core/Makefile.patch b/pkgs/by-name/st/stellar-core/Makefile.patch
new file mode 100644
index 000000000000..279b516448a6
--- /dev/null
+++ b/pkgs/by-name/st/stellar-core/Makefile.patch
@@ -0,0 +1,133 @@
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -117,7 +117,7 @@
+ 
+ RUST_TOOLCHAIN_FILE=$(top_srcdir)/rust-toolchain.toml
+ RUST_TOOLCHAIN_CHANNEL=$(shell sed -n 's/channel *= *"\([^"]*\)"/\1/p' $(RUST_TOOLCHAIN_FILE))
+-CARGO=cargo +$(RUST_TOOLCHAIN_CHANNEL)
++CARGO=cargo 
+ 
+ RUST_BUILD_DIR=$(top_builddir)/src/rust
+ RUST_BIN_DIR=$(RUST_BUILD_DIR)/bin
+@@ -156,7 +156,7 @@
+ 
+ $(RUST_CXXBRIDGE): Makefile $(RUST_TOOLCHAIN_FILE)
+ 	mkdir -p $(RUST_BIN_DIR)
+-	CARGO_HTTP_MULTIPLEXING=false $(CARGO) install --force --locked --root $(RUST_BUILD_DIR) cxxbridge-cmd --version 1.0.68
++	CARGO_HTTP_MULTIPLEXING=false $(CARGO) install --root $(RUST_BUILD_DIR) cxxbridge-cmd
+ 
+ rust/RustBridge.h: rust/src/lib.rs $(SRC_RUST_FILES) Makefile $(RUST_CXXBRIDGE)
+ 	$(RUST_CXXBRIDGE) $< --cfg test=false --header --output $@.tmp
+@@ -166,95 +166,6 @@
+ 	$(RUST_CXXBRIDGE) $< --cfg test=false --output $@.tmp
+ 	if cmp -s $@.tmp $@; then rm -v $@.tmp; else mv -v $@.tmp $@; fi
+ 
+-# This is just a convenience target for rebuilding the explicit depfiles we
+-# check in to this repo as a secondary check on the lockfiles in the soroban
+-# submodules. You should still carefully inspect them if they change!
+-
+-$(RUST_DEP_TREE_STAMP): $(wildcard rust/soroban/*/Cargo.*) Makefile $(RUST_TOOLCHAIN_FILE)
+-	rm -f $@
+-	for proto in $(ALL_SOROBAN_PROTOCOLS); \
+-	do \
+-		$(CARGO) tree --manifest-path rust/soroban/$${proto}/Cargo.toml --locked --package soroban-env-host --edges no-dev --target all \
+-		| sed -e "s@$(abspath $(top_srcdir))/@@g" > $(RUST_BUILD_DIR)/src/dep-trees/$${proto}-actual.txt ; \
+-		if ! diff -u rust/src/dep-trees/$${proto}-expect.txt $(RUST_BUILD_DIR)/src/dep-trees/$${proto}-actual.txt; \
+-		then \
+-			echo "dep trees differ, please update $${proto}-expect.txt or roll back submodule"; \
+-			exit 1; \
+-		fi; \
+-	done
+-	touch $@
+-
+-# This next build command looks a little weird but it's necessary. We have to
+-# provide an auxiliary metadata string (using RUSTFLAGS=-Cmetadata=$*)
+-# essentially manually marking-as-different the separate dependency trees
+-# associated with each copy of soroban. If we don't do this, then for various
+-# indirect dependencies of soroban -- dependencies that more-or-less _don't_
+-# differ between soroban versions -- we will wind up with two copies of the
+-# dependency's rlib with the same `StableCrateId` (a hash that rust uses to
+-# identify crates-and-versions) but with non-bit-identical content (due to
+-# various minor non-reproducible-build idiosyncrasies). And this "multiple
+-# StableCrateIds with bit-different content" situation in turn is considered a
+-# fatal error when trying to load that `StableCrateId` into the resulting
+-# binary, as we will be doing when we link multiple sorobans together. Rustc
+-# just crashes with a "StableCrateId collision" error.
+-#
+-# So to avoid that we make sure that _every_ time we compile a soroban, its
+-# indirect deps are always marked as _more different_ than they actually are.
+-# I.e. if the same version of the same dependency appears in soroban p21 and
+-# p22, they _would_ normally get called the same StableCrateId, but we pass
+-# RUSTFLAGS=-Cmetadata=p21 for one of them and RUSTFLAGS=-Cmetadata=p22 for the
+-# other, and that causes their "identities" to be considered distinct.
+-#
+-# Interestingly this does not appear to cause the final binary to get any
+-# bigger, so I guess LTO somehow identifies the duplicate symbols and merges
+-# them back together. Or something. Anyways it works and is the only portable
+-# and robust solution we've found to preventing the StableCrateId collision.
+-#
+-# We also have to be somewhat selective about the versions we pass the `next`
+-# feature to (only the most recent soroban) and the versions we pass the `tracy`
+-# features to (only those post-p22 versions that support the tracy delayed-init
+-# feature).
+-#
+-# We also have to sequentialize the builds of the sorobans after the
+-# dep-tree-stamp files and before the stellar-core build, because rustup gets
+-# invoked and it is not concurrency-safe.
+-#
+-# We also have to set pass all the CC, CXX, CFLAGS and CXXFLAGS we were called
+-# with explicitly, because make does not implicitly export them to its rules,
+-# but cargo needs them to build C++ files in build.rs files.
+-#
+-# We also have to pass CXXSTDLIB to those build.rs files, because they are
+-# sensitive to CXXFLAGS but also don't inspect them to see if they're setting
+-# -stdlib=libc++ or -stdlib=libstdc++
+-$(SOROBAN_LIBS_STAMP): $(wildcard rust/soroban/p*/Cargo.lock) Makefile $(RUST_DEP_TREE_STAMP) $(SRC_RUST_FILES) $(RUST_TOOLCHAIN_FILE)
+-	rm -f $@
+-	for proto in $(ALL_SOROBAN_PROTOCOLS) ; \
+-	do \
+-		FEATURE_FLAGS="" ; \
+-		case "$$proto" in \
+-			p21) \
+-				FEATURE_FLAGS="" \
+-			;; \
+-			$(SOROBAN_MAX_PROTOCOL)) \
+-				FEATURE_FLAGS="$(CARGO_FEATURE_TRACY) $(CARGO_FEATURE_NEXT)" \
+-			;; \
+-			*) \
+-				FEATURE_FLAGS="$(CARGO_FEATURE_TRACY)" \
+-			;; \
+-		esac ; \
+-		cd $(abspath $(RUST_BUILD_DIR))/soroban/$$proto && \
+-		CC="$(CC)" CXX="$(CXX)" LD="$(LD)" CFLAGS="$(CFLAGS)" CXXFLAGS="$(CXXFLAGS)" CXXSTDLIB="$(CXXSTDLIB)" LDFLAGS="$(LDFLAGS)" \
+-		RUSTFLAGS="-Cmetadata=$$proto $(RUSTFLAGS_ASAN)" \
+-		CARGO_NET_GIT_FETCH_WITH_CLI=true \
+-		$(CARGO) build \
+-			--package soroban-env-host \
+-			--$(RUST_PROFILE) \
+-			--locked \
+-			$$FEATURE_FLAGS \
+-		|| exit 1; \
+-	done
+-	touch $@
+-
+ # This one is also a bit challenging, though it's _less_ weird. What we're doing
+ # here is supplying multiple separate .rlibs -- one for each soroban linked into
+ # the binary -- to the crate build for the `stellar-core` crate. This is
+@@ -268,7 +179,7 @@
+ # them in as separate `--extern` arguments to a slightly-more-manual `cargo
+ # rustc` invocation, along with `-L dependency=...` flags to tell cargo where to
+ # find indirect deps of those .rlibs.
+-$(LIBRUST_STELLAR_CORE): $(RUST_HOST_DEPFILES) $(SRC_RUST_FILES) Makefile $(SOROBAN_LIBS_STAMP) $(RUST_TOOLCHAIN_FILE)
++$(LIBRUST_STELLAR_CORE): $(SRC_RUST_FILES) Makefile $(RUST_TOOLCHAIN_FILE)
+ 	rm -rf $(abspath $(RUST_TARGET_DIR))
+ 	CC="$(CC)" CXX="$(CXX)" LD="$(LD)" CFLAGS="$(CFLAGS)" CXXFLAGS="$(CXXFLAGS)" CXXSTDLIB="$(CXXSTDLIB)" LDFLAGS="$(LDFLAGS)" \
+ 	RUSTFLAGS="$(RUSTFLAGS_ASAN)" \
+@@ -276,7 +187,6 @@
+ 	$(CARGO) rustc \
+ 		--package stellar-core \
+ 		--$(RUST_PROFILE) \
+-		--locked \
+ 		--target-dir $(abspath $(RUST_TARGET_DIR)) \
+ 		$(CARGO_FEATURE_TRACY) $(CARGO_FEATURE_NEXT) $(CARGO_FEATURE_TESTUTILS) \
+ 		-- \
diff --git a/pkgs/by-name/st/stellar-core/cargo.patch b/pkgs/by-name/st/stellar-core/cargo.patch
new file mode 100644
index 000000000000..845ac34b3658
--- /dev/null
+++ b/pkgs/by-name/st/stellar-core/cargo.patch
@@ -0,0 +1,304 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -33,6 +33,12 @@
+ checksum = "9e1b586273c5702936fe7b7d6896644d8be71e6314cfe09d3167c95f712589e8"
+ 
+ [[package]]
++name = "bitflags"
++version = "1.3.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
++
++[[package]]
+ name = "cc"
+ version = "1.0.98"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -45,6 +51,38 @@
+ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
+ 
+ [[package]]
++name = "clap"
++version = "3.2.25"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "4ea181bf566f71cb9a5d17a59e1871af638180a18fb0035c92ae62b705207123"
++dependencies = [
++ "bitflags",
++ "clap_lex",
++ "indexmap 1.9.3",
++ "strsim",
++ "textwrap",
++]
++
++[[package]]
++name = "clap_lex"
++version = "0.2.4"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "2850f2f5a82cbf437dd5af4d49848fbdfc27c157c3d010345776f952765261c5"
++dependencies = [
++ "os_str_bytes",
++]
++
++[[package]]
++name = "codespan-reporting"
++version = "0.11.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "3538270d33cc669650c4b093848450d380def10c331d38c768e34cac80576e6e"
++dependencies = [
++ "termcolor",
++ "unicode-width",
++]
++
++[[package]]
+ name = "crate-git-revision"
+ version = "0.0.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -68,6 +106,19 @@
+ ]
+ 
+ [[package]]
++name = "cxxbridge-cmd"
++version = "1.0.68"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "08bf87cef93c3987aab9316b83fbf041a9a6fd19d0e08b0e9deb79321a58f766"
++dependencies = [
++ "clap",
++ "codespan-reporting",
++ "proc-macro2",
++ "quote",
++ "syn 1.0.109",
++]
++
++[[package]]
+ name = "cxxbridge-flags"
+ version = "1.0.97"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -81,7 +132,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -98,7 +149,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -151,6 +202,12 @@
+ 
+ [[package]]
+ name = "hashbrown"
++version = "0.12.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "8a9ee70c43aaf417c914396645a0fa852624801b24ebb7ae78fe8272889ac888"
++
++[[package]]
++name = "hashbrown"
+ version = "0.14.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7dfda62a12f55daeae5015f81b0baea145391cb4520f86c248fc615d72640d12"
+@@ -163,12 +220,22 @@
+ 
+ [[package]]
+ name = "indexmap"
++version = "1.9.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "bd070e393353796e801d209ad339e89596eb4c8d430d18ede6a1cced8fafbd99"
++dependencies = [
++ "autocfg",
++ "hashbrown 0.12.3",
++]
++
++[[package]]
++name = "indexmap"
+ version = "2.0.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "8adf3ddd720272c6ea8bf59463c04e0f93d0bbf7c5439b691bca2987e0270897"
+ dependencies = [
+  "equivalent",
+- "hashbrown",
++ "hashbrown 0.14.1",
+ ]
+ 
+ [[package]]
+@@ -265,7 +332,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -284,6 +351,12 @@
+ checksum = "3fdb12b2476b595f9358c5161aa467c2438859caa136dec86c26fdd2efe17b92"
+ 
+ [[package]]
++name = "os_str_bytes"
++version = "6.6.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "e2355d85b9a3786f481747ced0e0ff2ba35213a1f9bd406ed906554d7af805a1"
++
++[[package]]
+ name = "overload"
+ version = "0.1.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -440,7 +513,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -494,7 +567,7 @@
+  "serde",
+  "serde_json",
+  "stellar-xdr",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -527,6 +600,7 @@
+ dependencies = [
+  "base64",
+  "cxx",
++ "cxxbridge-cmd",
+  "itertools",
+  "log",
+  "rand",
+@@ -560,6 +634,23 @@
+ ]
+ 
+ [[package]]
++name = "strsim"
++version = "0.10.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "73473c0e59e6d5812c5dfe2a064a6444949f089e20eec9a2e5506596494e4623"
++
++[[package]]
++name = "syn"
++version = "1.0.109"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "72b64191b275b66ffe2469e8af2c1cfe3bafa67b529ead792a6d0160888b4237"
++dependencies = [
++ "proc-macro2",
++ "quote",
++ "unicode-ident",
++]
++
++[[package]]
+ name = "syn"
+ version = "2.0.39"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -571,6 +662,21 @@
+ ]
+ 
+ [[package]]
++name = "termcolor"
++version = "1.4.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "06794f8f6c5c898b3275aebefa6b8a1cb24cd2c6c79397ab15774837a0bc5755"
++dependencies = [
++ "winapi-util",
++]
++
++[[package]]
++name = "textwrap"
++version = "0.16.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "23d434d3f8967a09480fb04132ebe0a3e088c173e6d0ee7897abbdf4eab0f8b9"
++
++[[package]]
+ name = "thiserror"
+ version = "1.0.40"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -587,7 +693,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -677,6 +783,12 @@
+ checksum = "b15811caf2415fb889178633e7724bad2509101cde276048e013b9def5e51fa0"
+ 
+ [[package]]
++name = "unicode-width"
++version = "0.1.14"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7dd6e30e90baa6f72411720665d41d89b9a3d039dc45b8faea1ddd07f617f6af"
++
++[[package]]
+ name = "valuable"
+ version = "0.1.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -703,7 +815,7 @@
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "a58e28b80dd8340cb07b8242ae654756161f6fc8d0038123d679b7b99964fa50"
+ dependencies = [
+- "indexmap",
++ "indexmap 2.0.2",
+  "semver",
+ ]
+ 
+@@ -724,6 +836,15 @@
+ checksum = "ac3b87c63620426dd9b991e5ce0329eff545bccbbb34f3be09ff6fb6ab51b7b6"
+ 
+ [[package]]
++name = "winapi-util"
++version = "0.1.9"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "cf221c93e13a30d793f7645a0e7762c55d169dbb0a49671918a2319d289b10bb"
++dependencies = [
++ "windows-sys",
++]
++
++[[package]]
+ name = "winapi-x86_64-pc-windows-gnu"
+ version = "0.4.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -760,7 +881,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -771,7 +892,7 @@
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn",
++ "syn 2.0.39",
+ ]
+ 
+ [[package]]
+@@ -793,6 +914,15 @@
+  "windows-targets",
+ ]
+ 
++[[package]]
++name = "windows-sys"
++version = "0.59.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "1e38bc4d79ed67fd075bcc251a1c39b32a1776bbe92e5bef1f0bf1f8c531853b"
++dependencies = [
++ "windows-targets",
++]
++
+ [[package]]
+ name = "windows-targets"
+ version = "0.52.6"
diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 9485fa2fb2c0..b9e408d65209 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -1,49 +1,116 @@
 {
+  lib,
+  stdenv,
   autoconf,
   automake,
   bison,
   fetchFromGitHub,
-  fetchpatch,
   flex,
   gitMinimal,
-  lib,
   libpq,
   libtool,
   libunwind,
   pkg-config,
   ripgrep,
-  stdenv,
+  rustPlatform,
+  cargo,
+  rustc,
+  perl,
 }:
 
+let
+  p21 = rustPlatform.buildRustPackage {
+    pname = "rs-soroban-env";
+    version = "21.2.2";
+
+    src = fetchFromGitHub {
+      owner = "stellar";
+      repo = "rs-soroban-env";
+      rev = "7eeddd897cfb0f700f938b0c8d6f0541150d1fcb";
+      hash = "sha256-jM/4rYaLdYLdD88cq3dJYOZeZbSiTjyLjv6wGfrX3PI=";
+      leaveDotGit = true;
+    };
+
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-cUhi2YennW+tukwf0woP69bqf1ZMsQ4JDeNqpk0jYjg=";
+
+    nativeBuildInputs = [ gitMinimal ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r target $out
+      cp -rf target/*-*/release/* $out/release
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Rust environment for Soroban contracts";
+      homepage = "https://github.com/stellar/rs-soroban-env";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux;
+    };
+  };
+  p22 = rustPlatform.buildRustPackage {
+    pname = "rs-soroban-env";
+    version = "22.0.0";
+
+    src = fetchFromGitHub {
+      owner = "stellar";
+      repo = "rs-soroban-env";
+      rev = "1cd8b8dca9aeeca9ce45b129cd923992b32dc258";
+      hash = "sha256-DHcDzWN2ENv4zaVvIBP3qvUCec+cKPgb/9xsW+20cfg=";
+      leaveDotGit = true;
+    };
+
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-5mNAblS3TYXu5a1ThmIdbKC9hUg/3F8vUPvFex3G58U=";
+
+    nativeBuildInputs = [ gitMinimal ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r target $out
+      cp -rf target/*-*/release/* $out/release
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Rust environment for Soroban contracts";
+      homepage = "https://github.com/stellar/rs-soroban-env";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux;
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellar-core";
-  version = "19.14.0";
+  version = "22.1.0";
 
   src = fetchFromGitHub {
     owner = "stellar";
     repo = "stellar-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lxBn/T01Tsa7tid3mRJUigUwv9d3BAPZhV9Mp1lywBU=";
+    hash = "sha256-zrstzJ9Zy1ftFFu+vSMbPpfX6FipIG2blazkZLwTMgc=";
     fetchSubmodules = true;
   };
 
   patches = [
-    # Fix gcc-13 build failure due to missing <stdexcept> include
-    #   https://github.com/stellar/medida/pull/34
-    (fetchpatch {
-      name = "gcc-13-p1.patch";
-      url = "https://github.com/stellar/medida/commit/f91354b0055de939779d392999975d611b1b1ad5.patch";
-      stripLen = 1;
-      extraPrefix = "lib/libmedida/";
-      hash = "sha256-iVeSUY5Rcy62apIKJdbcHGgxAxpQCkygf85oSjbTTXU=";
-    })
-    (fetchpatch {
-      name = "gcc-13-p2.patch";
-      url = "https://github.com/stellar/stellar-core/commit/477b3135281b629554cabaeacfcdbcdc170aa335.patch";
-      hash = "sha256-UVRcAIA5LEaCn16lWfhg19UU7b/apigzTsfPROLZtYg=";
-    })
+    # add cxxbridge-cmd
+    ./cargo.patch
+    ./Makefile.patch
   ];
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    # add cxxbridge-cmd
+    patches = [ ./cargo.patch ];
+    hash = "sha256-N5srZDD+J17k3pGgK4sNWm46Sgav/4/5b9G/K0UUK00=";
+  };
+
   nativeBuildInputs = [
     automake
     autoconf
@@ -51,11 +118,13 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     pkg-config
     ripgrep
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    perl
   ];
 
-  buildInputs = [
-    libunwind
-  ];
+  buildInputs = [ libunwind ];
 
   propagatedBuildInputs = [
     bison
@@ -66,9 +135,14 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   preConfigure = ''
+    patchShebangs .
+    ln -s ${p21} src/rust/soroban/p21/target
+    ln -s ${p22} src/rust/soroban/p22/target
+    export CARGO_HOME=$PWD/.cargo
     # Due to https://github.com/NixOS/nixpkgs/issues/8567 we cannot rely on
     # having the .git directory present, so directly provide the version
-    substituteInPlace src/Makefile.am --replace '$$vers' 'stellar-core ${finalAttrs.version}';
+    substituteInPlace src/Makefile.am \
+      --replace-fail '$$vers' 'stellar-core ${finalAttrs.version}';
 
     # Everything needs to be staged in git because the build uses
     # `git ls-files` to search for source files to compile.
