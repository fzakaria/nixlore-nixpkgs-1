From: =?utf-8?q?Moritz_B=C3=B6hme?= <mail@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badgemagic-rs: init at 0-unstable-2025-07-15
Date: Sun, 29 Dec 2024 14:10:17 +0000
Message-ID: <369134.patch.3aa53a417b9b@nixpkgs.nixlore.dev>
In-Reply-To: <369134@nixpkgs.nixlore.dev>
References: <369134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369134/commits/3aa53a417b9b77e76d61046e9ca5e278f618fffb
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/ba/badgemagic-rs/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ba/badgemagic-rs/package.nix

diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
new file mode 100644
index 000000000000..c5ab34ff9b94
--- /dev/null
+++ b/pkgs/by-name/ba/badgemagic-rs/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, dbus
+, udev
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "badgemagic-rs";
+  version = "0-unstable-2025-07-15";
+
+  src = fetchFromGitHub {
+    owner = "fossasia";
+    repo = "badgemagic-rs";
+    rev = "5d745ab";
+    hash = "sha256-IyPUPNbXkLNz/cuzVuzrD2iCE1ddeO3xkAOKhbrNU+k=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-oaJo3crPA06n8vYJFlwgZjJ8zNGjIfQ6lTltlkb9Bbk=";
+  buildFeatures = [ "cli" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    udev
+  ];
+
+  meta = {
+    description = "Badge Magic in Rust";
+    homepage = "https://github.com/fossasia/badgemagic-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MoritzBoehme ];
+    mainProgram = "badgemagic";
+  };
+}
