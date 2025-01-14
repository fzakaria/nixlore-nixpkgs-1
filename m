From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] defaultCrateOverrides: remove
Date: Tue, 14 Jan 2025 13:50:34 +0000
Message-ID: <373744.patch.d959ad629092@nixpkgs.nixlore.dev>
In-Reply-To: <373744@nixpkgs.nixlore.dev>
References: <373744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744/commits/d959ad6290924657d49523ba0acd0cd9eeb5c18a
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 .../rust/default-crate-overrides.nix          | 372 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 4 files changed, 3 insertions(+), 374 deletions(-)
 delete mode 100644 pkgs/build-support/rust/default-crate-overrides.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index bdd48a408f29..6c0d6d915d27 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -263,6 +263,8 @@
 
 - `buildRustCrate` build helper has been removed as it was only used by out-of-tree packages
 
+- `defaultCrateOverrides` have been removed as they were only used by `buildRustCrate`
+
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
   2.0](https://github.com/containerd/containerd/blob/main/docs/containerd-2.0.md) documentation for more
   details.
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
deleted file mode 100644
index 407f7e652c38..000000000000
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ /dev/null
@@ -1,372 +0,0 @@
-{ lib
-, stdenv
-, alsa-lib
-, atk
-, autoconf
-, automake
-, cairo
-, capnproto
-, clang
-, cmake
-, curl
-, darwin
-, dbus
-, dbus-glib
-, fontconfig
-, foundationdb
-, freetype
-, gdk-pixbuf
-, glib
-, gmp
-, gobject-introspection
-, graphene
-, gtk3
-, gtk4
-, libevdev
-, libgit2
-, libsodium
-, libsoup_3
-, libssh2
-, libtool
-, linux-pam
-, llvmPackages
-, nettle
-, openssl
-, pango
-, pkg-config
-, postgresql
-, protobuf
-, python3
-, rdkafka
-, seatd # =libseat
-, sqlite
-, udev
-, webkitgtk_4_1
-, zlib
-, buildPackages
-, ...
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-in
-{
-  alsa-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ alsa-lib ];
-  };
-
-  cairo-rs = attrs: {
-    buildInputs = [ cairo ];
-  };
-
-  cairo-sys-rs = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ cairo ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  capnp-rpc = attrs: {
-    nativeBuildInputs = [ capnproto ];
-  };
-
-  cargo = attrs: {
-    buildInputs = [ openssl zlib curl ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreFoundation Security ];
-  };
-
-  libz-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ zlib ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  curl-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ zlib curl ];
-    propagatedBuildInputs = [ curl zlib ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  dbus = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ dbus ];
-  };
-
-  evdev-sys = attrs: {
-    nativeBuildInputs = [
-      pkg-config
-    ] ++ lib.optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
-      python3
-      autoconf
-      automake
-      libtool
-    ];
-    buildInputs = [ libevdev ];
-
-    # This prevents libevdev's build.rs from trying to `git fetch` when HOST!=TARGET
-    prePatch = ''
-      touch libevdev/.git
-    '';
-  };
-
-  expat-sys = attrs: {
-    nativeBuildInputs = [ cmake ];
-  };
-
-  foundationdb-sys = attrs: {
-    buildInputs = [ foundationdb ];
-    # needed for 0.4+ release, when the FFI bindings are auto-generated
-    #
-    # patchPhase = ''
-    #   substituteInPlace ./foundationdb-sys/build.rs \
-    #     --replace /usr/local/include ${foundationdb.dev}/include
-    # '';
-  };
-
-  foundationdb = attrs: {
-    buildInputs = [ foundationdb ];
-  };
-
-  freetype-sys = attrs: {
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [ freetype ];
-  };
-
-  glib-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ glib ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  gobject-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ dbus-glib ];
-  };
-
-  gio-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ dbus-glib ];
-  };
-
-  gdk-pixbuf = attrs: {
-    buildInputs = [ dbus-glib gdk-pixbuf ];
-  };
-
-  gdk-pixbuf-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ gdk-pixbuf ];
-  };
-
-  gdk-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ gtk3 ]; # libgdk-3
-  };
-
-  gdkx11-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ gtk3 ];
-  };
-
-  gtk-sys = attrs: {
-    buildInputs = [ gtk3 ];
-    nativeBuildInputs = [ pkg-config ];
-  };
-
-  gtk4-sys = attrs: {
-    buildInputs = [ gtk4 ];
-    nativeBuildInputs = [ pkg-config ];
-  };
-
-  gdk4-sys = attrs: {
-    buildInputs = [ gtk4 ];
-    nativeBuildInputs = [ pkg-config ];
-  };
-
-  gsk4-sys = attrs: {
-    buildInputs = [ gtk4 ];
-    nativeBuildInputs = [ pkg-config ];
-  };
-
-  libgit2-sys = attrs: {
-    LIBGIT2_SYS_USE_PKG_CONFIG = true;
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ openssl zlib libgit2 ];
-  };
-
-  libseat-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ seatd ];
-  };
-
-  libsqlite3-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ sqlite ];
-  };
-
-  libssh2-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ openssl zlib libssh2 ];
-  };
-
-  libdbus-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ dbus ];
-  };
-
-  libudev-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ udev ];
-  };
-
-  graphene-sys = attrs: {
-    nativeBuildInputs = [ pkg-config gobject-introspection ];
-    buildInputs = [ graphene ];
-  };
-
-  javascriptcore-rs-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ webkitgtk_4_1 ];
-  };
-
-  nettle-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ nettle clang ];
-    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
-  };
-
-  openssl = attrs: {
-    buildInputs = [ openssl ];
-  };
-
-  openssl-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ openssl ];
-  };
-
-  opentelemetry-proto = attrs: {
-    nativeBuildInputs = [ protobuf ];
-  };
-
-  pam-sys = attr: {
-    buildInputs = [ linux-pam ];
-  };
-
-  pango-sys = attr: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ pango ];
-  };
-
-  pq-sys = attr: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ postgresql ];
-  };
-
-  prost-build = attr: {
-    nativeBuildInputs = [ protobuf ];
-  };
-
-  prost-wkt-types = attr: {
-    nativeBuildInputs = [ protobuf ];
-  };
-
-  rdkafka-sys = attr: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ rdkafka ];
-  };
-
-  rink = attrs: {
-    buildInputs = [ gmp ];
-    crateBin = [{ name = "rink"; path = "src/bin/rink.rs"; }];
-  };
-
-  security-framework-sys = attr: {
-    propagatedBuildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-  };
-
-  sequoia-openpgp = attrs: {
-    buildInputs = [ gmp ];
-  };
-
-  sequoia-openpgp-ffi = attrs: {
-    buildInputs = [ gmp ];
-  };
-
-  sequoia-ipc = attrs: {
-    buildInputs = [ gmp ];
-  };
-
-  sequoia-guide = attrs: {
-    buildInputs = [ gmp ];
-  };
-
-  pangocairo-sys = attr: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ pango ];
-  };
-
-  sequoia-store = attrs: {
-    nativeBuildInputs = [ capnproto ];
-    buildInputs = [ sqlite gmp ];
-  };
-
-  sequoia-sq = attrs: {
-    buildInputs = [ sqlite gmp ];
-  };
-
-  sequoia-tool = attrs: {
-    nativeBuildInputs = [ capnproto ];
-    buildInputs = [ sqlite gmp ];
-  };
-
-  serde_derive = attrs: {
-    buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-  };
-
-  servo-fontconfig-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ freetype fontconfig ];
-  };
-
-  soup3-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ libsoup_3 ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  thrussh-libsodium = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ libsodium ];
-  };
-
-  tonic-reflection = attrs: {
-    nativeBuildInputs = [ protobuf ];
-  };
-
-  webkit2gtk-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ webkitgtk_4_1 ];
-    extraLinkFlags = [ "-L${zlib.out}/lib" ];
-  };
-
-  xcb = attrs: {
-    buildInputs = [ python3 ];
-  };
-
-  atk-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ atk ];
-  };
-
-  # Assumes it can run Command::new(env::var("CARGO")).arg("locate-project")
-  # https://github.com/bkchr/proc-macro-crate/blame/master/src/lib.rs#L244
-  proc-macro-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
-    prePatch = (attrs.prePatch or "") + ''
-      substituteInPlace \
-        src/lib.rs \
-        --replace-fail \
-        'env::var("CARGO").map_err(|_| Error::CargoEnvVariableNotSet)?' \
-        '"${lib.getBin buildPackages.cargo}/bin/cargo"'
-    '';
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 301beb2b9e4d..8d67a83f55d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -296,6 +296,7 @@ mapAliases {
   deadpixi-sam = deadpixi-sam-unstable;
 
   debugedit-unstable = throw "'debugedit-unstable' has been renamed to/replaced by 'debugedit'"; # Converted to throw 2024-10-17
+  defaultCrateOverrides = throw "'defaultCrateOverrides' have been removed from nixpkgs and will be maintained out of tree"; # Added 2025-01-14
   deltachat-electron = throw "'deltachat-electron' has been renamed to/replaced by 'deltachat-desktop'"; # Converted to throw 2024-10-17
 
   demjson = with python3Packages; toPythonApplication demjson; # Added 2022-01-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc118f79da5e..cff73b955577 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6653,8 +6653,6 @@ with pkgs;
     inherit (linuxPackages) perf;
   };
 
-  defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
-
   cargo-audit = callPackage ../development/tools/rust/cargo-audit {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
