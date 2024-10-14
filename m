From: =?utf-8?q?Jo=C3=ABl_Miramon?= <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leddy: init at 0.1.0-unstable-2024-04-05
Date: Mon, 14 Oct 2024 20:04:32 +0000
Message-ID: <348613.patch.8f8932152128@nixpkgs.nixlore.dev>
In-Reply-To: <348613@nixpkgs.nixlore.dev>
References: <348613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348613/commits/8f8932152128fc939774a708f4c7bd04bdb93c23
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leddy/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/le/leddy/package.nix

diff --git a/pkgs/by-name/le/leddy/package.nix b/pkgs/by-name/le/leddy/package.nix
new file mode 100644
index 000000000000..b78b5a3b79ec
--- /dev/null
+++ b/pkgs/by-name/le/leddy/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  hidapi,
+  udev,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "leddy";
+  version = "0.1.0-unstable-2024-10-15";
+  src = fetchFromGitHub {
+    owner = "XanClic";
+    repo = pname;
+    rev = "fd259425980df17bd761006a1ccef93e23bfdad6";
+    hash = "sha256-7t+E47odtayw26AnhtkxIWr0TxDwruEjP3Af3ajmVAA=";
+  };
+  cargoHash = "sha256-99qPo5Nsu8pLMT5EIpQ/+F0o/00Y5gQ9T0z5+gxUcww=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    hidapi
+    udev
+  ];
+  doCheck = false; # no tests
+
+  meta = {
+    description = "LED controller for the Fnatic miniStreak and Fnatic Streak keyboards";
+    homepage = "https://github.com/XanClic/leddy";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jmir ];
+    mainProgram = "leddy";
+  };
+}
