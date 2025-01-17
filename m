From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] firezone-relay: init at unstable-2025-03-15
Date: Fri, 17 Jan 2025 21:47:26 +0000
Message-ID: <374647.patch.dabc45ca83fe@nixpkgs.nixlore.dev>
In-Reply-To: <374647@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647/commits/dabc45ca83fe8c35a653dfbb02310e40e6da5874
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firezone-relay/package.nix | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/fi/firezone-relay/package.nix

diff --git a/pkgs/by-name/fi/firezone-relay/package.nix b/pkgs/by-name/fi/firezone-relay/package.nix
new file mode 100644
index 000000000000..45dac6e2415a
--- /dev/null
+++ b/pkgs/by-name/fi/firezone-relay/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "firezone-relay";
+  version = "0-unstable-2025-03-15";
+  src = fetchFromGitHub {
+    owner = "firezone";
+    repo = "firezone";
+    rev = "09fb5f927410503b0d6e7fc6cf6a2ba06cb5a281";
+    hash = "sha256-qDeXAzOeTenL6OIsun/rEfPMo62mQT7RhJEmqemzMsM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-uqy4GgYaSX2kM4a37093lHmhvOtNUhkEs6/ZS1bjuYo=";
+  sourceRoot = "${src.name}/rust";
+  buildAndTestSubdir = "relay";
+  RUSTFLAGS = "--cfg system_certs";
+
+  # Required to remove profiling arguments which conflict with this builder
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  meta = {
+    description = "STUN/TURN server for the Firezone zero-trust access platform";
+    homepage = "https://github.com/firezone/firezone";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      oddlama
+      patrickdag
+    ];
+    mainProgram = "firezone-relay";
+  };
+}
