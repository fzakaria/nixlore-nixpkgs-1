From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] packetry: init at 0.1.0
Date: Sat, 03 Aug 2024 20:18:36 +0000
Message-ID: <332070.patch.64911dd77b5d@nixpkgs.nixlore.dev>
In-Reply-To: <332070@nixpkgs.nixlore.dev>
References: <332070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332070/commits/64911dd77b5d163042dbd1c4aae68bdc66ea3214
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packetry/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pa/packetry/package.nix

diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
new file mode 100644
index 000000000000..8abfb143b897
--- /dev/null
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libusb1,
+  glib,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  gtk4,
+  graphene,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "packetry";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "greatscottgadgets";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-GmEv7wkYpSM3ds5AHGa+1IiuAdI2O793d+VtSU9vqag=";
+  };
+
+  cargoHash = "sha256-SxJIpK6Vzgl7QEGnnUOn4ejroPHWKieLRLMpLscEhs4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libusb1
+    glib
+    gdk-pixbuf
+    cairo
+    pango
+    gtk4
+    graphene
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A fast, intuitive USB 2.0 protocol analysis application for use with Cynthion.";
+    homepage = "https://github.com/greatscottgadgets/packetry";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ carlossless ];
+  };
+}
