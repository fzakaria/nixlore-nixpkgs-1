From: "Ben Webb" <benjaminedwardwebb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openleadr-rs: init at v0.1.3
Date: Sun, 27 Oct 2024 22:54:35 +0000
Message-ID: <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
In-Reply-To: <351771@nixpkgs.nixlore.dev>
References: <351771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351771/commits/079c7de13847a78fa54f09112ffb7f6d21cb4875
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openleadr-rs is an implementation of the OpenADR 3.0 standard, which
allows distributed energy resources (DERs) to communicate price and
control signals to electric power utilities and system operators as part
of a smart grid. It's an upgrade of the existing openleadr-python
project that supported the OpenADR 2.0 standard. It's backed by the
Linux Foundation.

The package builds both client (virtual end node) and server (virtual
top node) binaries. The service is compiled with the project's builtin
oauth functionality and with postgres as the expected storage backend.

Following upstream instructions, the virtual top node (VTN) server can
be started with

    rm -rf /tmp/openleadr-rs
    git clone git@github.com:OpenLEADR/openleadr-rs.git /tmp/openleadr-rs >/dev/null 2>&1
    nixpkgsRepository="$PWD"
    cd /tmp/openleadr-rs || exit 1
    # I encountered an issue starting the postgres 18 image, so downgraded to 16.
    sed --in-place s/postgres:18/postgres:16/ docker-compose.yml
    docker image rm ghcr.io/tweedegolf/postgres:16 >/dev/null 2>&1
    . /tmp/openleadr-rs/.env
    docker compose up db --detach >/dev/null 2>&1
    cargo sqlx migrate run
    cd "$nixpkgsRepository" || exit 1
    storePath=$(nix-build -A openleadr-rs)
    DATABASE_URL="$DATABASE_URL" "$storePath/bin/openleadr-vtn" &
    vtnPid="$!"
    curl --fail http://127.0.0.1:3000/health && echo ""
    kill "$vtnPid"

These commands must be run from nixpkgs repository at this commit and
with git, rust toolchain, and docker available.

See: https://github.com/OpenLEADR/openleadr-rs
See: https://github.com/OpenLEADR/openleadr-python
See: https://openleadr.org/
See: https://lfenergy.org/projects/openleadr/
See: https://www.openadr.org/overview
See: https://en.wikipedia.org/wiki/Distributed_generation
---
 pkgs/by-name/op/openleadr-rs/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/op/openleadr-rs/package.nix

diff --git a/pkgs/by-name/op/openleadr-rs/package.nix b/pkgs/by-name/op/openleadr-rs/package.nix
new file mode 100644
index 000000000000..c7510c1c3b9b
--- /dev/null
+++ b/pkgs/by-name/op/openleadr-rs/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "openleadr-rs";
+  version = "v0.1.3";
+  src = fetchFromGitHub {
+    owner = "OpenLEADR";
+    repo = "openleadr-rs";
+    rev = version;
+    hash = "sha256-GaP3D711xahPHTfmr6m0Gty0qB/ceyoCpc8w/fTIOVM=";
+  };
+  cargoHash = "sha256-x3nQfwkz0R5ILgyaECtKqBsxSXFoSEqRdbs4Zp7taFM=";
+  # Disable sqlx crate's compile-time checks that require a live database.
+  # See https://github.com/launchbadge/sqlx/blob/main/sqlx-cli/README.md#force-building-in-offline-mode
+  # and https://docs.rs/sqlx/latest/sqlx/macro.query.html#offline-mode
+  SQLX_OFFLINE = "true";
+  # Disable tests. Several tests in the client require a live database
+  # connection. We avoid this by disabling all tests. This is bad, and there
+  # is an outstanding issue on the upstream project's board to avoid depending
+  # on live database connections inside tests. Perhaps there's a good way to
+  # spin up a database in the context of the nix build for testing, but I
+  # don't know it.
+  # See https://github.com/orgs/OpenLEADR/projects/1?pane=issue&itemId=83420564
+  doCheck = false;
+  meta = {
+    description = "OpenADR 3.0 VTN and VEN implementation in Rust";
+    longDescription = ''
+      OpenADR is a protocol for automated demand-response in electricity
+      grids, like dynamic pricing or load shedding. The OpenADR alliance is
+      responsible for the standard, which can be downloaded free of charge.
+      This is an OpenADR 3.0 client (VEN) library and a server (VTN)
+      implementation, both written in Rust.
+    '';
+    homepage = "https://github.com/OpenLEADR/openleadr-rs";
+    license = with lib.licenses; [ mit ]; # Also licensed under Apache 2.0.
+    maintainers = with lib.maintainers; [ benjaminedwardwebb ];
+    platforms = lib.platforms.linux;
+  };
+}
