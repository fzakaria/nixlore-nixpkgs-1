From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added bevy skein package declaration file
Date: Sat, 05 Apr 2025 08:47:03 +0000
Message-ID: <396259.patch.8d80f16e98b0@nixpkgs.nixlore.dev>
In-Reply-To: <396259@nixpkgs.nixlore.dev>
References: <396259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396259/commits/8d80f16e98b030d6b02c0a544a67c136b91a1a2e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_skein/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/be/bevy_skein/package.nix

diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
new file mode 100644
index 000000000000..222663b970a0
--- /dev/null
+++ b/pkgs/by-name/be/bevy_skein/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+  alsa-lib,
+  udev,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "bevy_skein";
+  version = "0.2.0-rc.1";
+  src = fetchFromGitHub {
+    owner = "rust-adventure";
+    repo = "skein";
+    rev = "main";
+    hash = "sha256-OjOb+bAWApHIjt4EsfM/fscB7T5chArRuUGb5RbYuTk=";
+  };
+
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+    outputHashes = {
+      # You'll need to add output hashes for any git dependencies here
+    };
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isLinux [
+      alsa-lib
+      udev
+    ] # Add ALSA for Linux
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  meta = with lib; {
+    description = "Convert glTF extras to Bevy Components using reflection";
+    homepage = "https://github.com/rust-adventure/skein";
+    license = licenses.mit;
+    maintainers = with maintainers; [ guelakais ];
+    platforms = platforms.all;
+  };
+}
