From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authenticator-rs: init at 0.7.6
Date: Tue, 14 Nov 2023 05:35:45 +0000
Message-ID: <267371.patch.0f455b4a7ab1@nixpkgs.nixlore.dev>
In-Reply-To: <267371@nixpkgs.nixlore.dev>
References: <267371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371/commits/0f455b4a7ab1aeb799dd435fe98f6f79ba4ae644
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging this application was a little more challenging than I expected,
but not too bad. I learned a lot!

* The version numbers in the repository didn't match the version numbers
  in the metadata. The metadata was 0.1 and 0.0.1; the repository is 0.7.6.
  PR upstream: https://github.com/grumlimited/authenticator-rs/pull/139

  For this revision, I use `sed` instead of of pulling in the patch
  upstream, since it needs to re-generate Cargo.lock and I didn't want
  to do that as part of packaging for nixpkgs.

* The install process uses a hand-written Makefile that baked in
  assumptions about `/usr`. It also re-compiled the source.
  PR upstream: https://github.com/grumlimited/authenticator-rs/pull/138
---
 pkgs/by-name/au/authenticator-rs/package.nix | 77 ++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/au/authenticator-rs/package.nix

diff --git a/pkgs/by-name/au/authenticator-rs/package.nix b/pkgs/by-name/au/authenticator-rs/package.nix
new file mode 100644
index 000000000000..8b1b3ddd7efa
--- /dev/null
+++ b/pkgs/by-name/au/authenticator-rs/package.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, rustPlatform
+, glib
+, gtk3
+, meson
+, ninja
+, openssl
+, pkg-config
+, sqlite
+, libxml2 # for xmllint
+, wrapGAppsHook
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "authenticator-rs";
+  version = "0.7.6";
+
+  src = fetchFromGitHub {
+    owner = "grumlimited";
+    repo = "authenticator-rs";
+    rev = version;
+    sha256 = "sha256-zof+RMjp1y8pizWgBm+GYrHOyvAe2et3nGLO4hZ8/+o=";
+  };
+
+  cargoSha256 = "sha256-RWT60myX3kX8xdeMLueSec3tcle/OB/Qy/QI0yZ/xYQ=";
+
+  nativeBuildInputs = [ meson pkg-config glib libxml2 ninja wrapGAppsHook ];
+  buildInputs = [ gtk3 openssl sqlite ];
+
+  postUnpack = ''
+    # The build version is actually ${version}; the source is wrong.
+    # https://github.com/grumlimited/authenticator-rs/pull/139
+    sed -i "s,0\.0\.1,${version}," source/meson.build source/Cargo.{toml,lock}
+
+    # Fix paths to load from the Nix store.
+    substituteInPlace source/src/main.rs --replace /usr/share $out/share
+  '';
+
+  patches = [
+    # Fix Makefile to allow installing into the Nix store
+    # https://github.com/grumlimited/authenticator-rs/pull/138
+    (fetchpatch {
+      url = "https://github.com/grumlimited/authenticator-rs/commit/42500547753cb82bea060139cd79bae96b4ffa50.patch";
+      sha256 = "sha256-OPmNLM1CLS1zYxQfRDp4Tg5K3SxaOJvS1DO8F9tVAiU=";
+    })
+  ];
+
+  preInstall = ''
+    make install-gresource bindir=$out/bin sharedir=$out/share PREFIX=/ DESTDIR=$out
+  '';
+
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  # `authenticator-rs` only needs Ninja for the Meson build, not for anything else.
+  dontUseNinjaBuild = true;
+  dontUseNinjaCheck = true;
+  dontUseNinjaInstall = true;
+
+  # Skip tests which need a network connection to download assets from the BBC (!)
+  checkFlags = [
+    "--skip helpers::icon_parser::tests::download"
+    "--skip helpers::icon_parser::tests::html"
+  ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ philiptaron ];
+    description = "TOTP MFA/2FA application written in Rust and GTK3";
+    license = licenses.gpl3Plus;
+    homepage = "https://github.com/grumlimited/authenticator-rs";
+    mainProgram = "authenticator-rs";
+  };
+}
