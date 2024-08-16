From: "sumoduduk" <sumoduduk13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] termusix: init at 0.1.0
Date: Fri, 16 Aug 2024 03:26:39 +0000
Message-ID: <335011.patch.282099c9ef5a@nixpkgs.nixlore.dev>
In-Reply-To: <335011@nixpkgs.nixlore.dev>
References: <335011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335011/commits/282099c9ef5aba79346737aa6261a76cda2ba87a
X-GitHub-Login: sumoduduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termusix/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/te/termusix/package.nix

diff --git a/pkgs/by-name/te/termusix/package.nix b/pkgs/by-name/te/termusix/package.nix
new file mode 100644
index 000000000000..f7297f5f4224
--- /dev/null
+++ b/pkgs/by-name/te/termusix/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  darwin,
+  alsa-lib,
+  libiconv,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "termusix";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "sumoduduk";
+    repo = "termusix";
+    rev = "v${version}";
+    hash = "sha256-N8BdOYcMFadQnVn9rrgfSjfTN4RoNknGkwXQmepLo40=";
+  };
+
+  cargoHash = "sha256-s/bKh/vtkZl/2Mdp0Z/KOViKwumYmJ8MH0W8cy8nYPM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.CoreAudio
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.AudioUnit
+      darwin.apple_sdk.frameworks.AudioToolbox
+      darwin.apple_sdk.frameworks.Foundation
+      libiconv
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      alsa-lib
+    ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A terminal-based music player with a user-friendly terminal UI, built with Rust";
+    homepage = "https://github.com/sumoduduk/termusix";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [sumoduduk];
+    mainProgram = "termusix";
+  };
+}
