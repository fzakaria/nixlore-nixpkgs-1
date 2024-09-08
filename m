From: "Freya Arbjerg" <freya@arbjerg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-weather: init at 0.0.2
Date: Sun, 08 Sep 2024 09:37:56 +0000
Message-ID: <340477.patch.f3b454ec8e6b@nixpkgs.nixlore.dev>
In-Reply-To: <340477@nixpkgs.nixlore.dev>
References: <340477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340477/commits/f3b454ec8e6b923c226e39ef634153ad3adf20be
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-weather/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-weather/package.nix

diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
new file mode 100644
index 000000000000..26fbbe36bf9c
--- /dev/null
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nix-weather";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cafkafk";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-4zcdQ28MejGgdyZgqQD2XHWj/PBDq4aW78jyeBDv2h8=";
+  };
+
+  cargoHash = "sha256-Hj9cB1CY6SEwwin85QnDy9+0dMhlKdnp2IE2yM5a9C8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "Check Cache Availablility of NixOS Configurations";
+    longDescription = ''
+      fast rust tool to check availability of your entire system in caches. It so to speak "checks the weather" before going to update.
+
+      Heavily inspired by guix weather.
+    '';
+    homepage = "https://git.fem.gg/cafkafk/nix-weather";
+    changelog = "https://git.fem.gg/cafkafk/nix-weather/releases/tag/v${version}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      freyacodes
+      cafkafk
+    ];
+    mainProgram = "nix-weather";
+    platforms = lib.platforms.all;
+  };
+}
