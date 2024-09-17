From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moq-relay: init at v0.6.0
Date: Tue, 17 Sep 2024 17:40:45 +0000
Message-ID: <342588.patch.cc2159ffd498@nixpkgs.nixlore.dev>
In-Reply-To: <342588@nixpkgs.nixlore.dev>
References: <342588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342588/commits/cc2159ffd498cf1bb9fc1d28b59fd8c7b5ccff21
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moq-relay/package.nix | 35 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mo/moq-relay/package.nix

diff --git a/pkgs/by-name/mo/moq-relay/package.nix b/pkgs/by-name/mo/moq-relay/package.nix
new file mode 100644
index 000000000000..055b5fc052e9
--- /dev/null
+++ b/pkgs/by-name/mo/moq-relay/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libressl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "moq-relay";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kixelated";
+    repo = "moq-rs";
+    rev = "moq-relay-v${version}";
+    hash = "sha256-J9f+opePgvtsi7LfK7cH0kScB5xfZttY0Nrg89cypMs=";
+  };
+
+  cargoHash = "sha256-34bvlV7IJ0bn6Ghr6qH8Yh08xt2v17Mnj2Ej0h1pHM4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libressl ];
+
+  meta = with lib; {
+    description = "Media Over QUIC relay server";
+    mainProgram = "moq-relay";
+    homepage = "https://quic.video/";
+    license = licenses.asl20;
+    changelog = "https://github.com/kixelated/moq-rs/releases/tag/moq-relay-v${version}";
+    maintainers = with maintainers; [ therishidesai ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bdcb54718e7..4be771e91b40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5828,6 +5828,10 @@ with pkgs;
 
   mousetweaks = callPackage ../applications/accessibility/mousetweaks { };
 
+  moq-relay = callPackage ../by-name/mo/moq-relay/package.nix {
+    inherit libressl pkg-config;
+  };
+
   mp3blaster = callPackage ../applications/audio/mp3blaster { };
 
   mp3cat = callPackage ../tools/audio/mp3cat { };
