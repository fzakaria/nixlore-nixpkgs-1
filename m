From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 08:29:59 +0000
Message-ID: <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
In-Reply-To: <396769@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769/commits/5ae916e2045dabfaa70efabdaf9032505d05f780
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_skein/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/be/bevy_skein/package.nix

diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
new file mode 100644
index 000000000000..0c89840b5cc1
--- /dev/null
+++ b/pkgs/by-name/be/bevy_skein/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  alsa-lib,
+  udev,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bevy_skein";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "rust-adventure";
+    repo = "skein";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pyO3/jMzlbjxv7XP9xtwR0KhXMmcQITzmBpDebP2d5Q=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Q/6s4nLKrIfbJ+rJCsEiT5XnEp3mAS9K74L0iR4LYdU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isLinux [
+      alsa-lib
+      udev
+    ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert glTF extras to Bevy Components using reflection";
+    homepage = "https://github.com/rust-adventure/skein";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+  };
+})
