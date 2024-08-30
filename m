From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] braille-printer-app: init at unstable-2022-11-25
Date: Fri, 30 Aug 2024 10:20:23 +0000
Message-ID: <338374.patch.a66adab65d88@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/a66adab65d88f3259ca56ac80d2b849ec4b19f3e
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../br/braille-printer-app/package.nix        | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/br/braille-printer-app/package.nix

diff --git a/pkgs/by-name/br/braille-printer-app/package.nix b/pkgs/by-name/br/braille-printer-app/package.nix
new file mode 100644
index 000000000000..d506c45b904c
--- /dev/null
+++ b/pkgs/by-name/br/braille-printer-app/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  cups,
+  liblouis,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "braille-printer-app";
+  version = "0-unstable-2022-11-25";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "braille-printer-app";
+    rev = "9304787c0797c5d99a5a0d17493c9c2b21865bc8";
+    hash = "sha256-kq1zIqp26I5/4De5PxvDEulhlzn5mQ2HnDNzO6H4Dac=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    cups
+    liblouis
+  ];
+
+  postConfigure = ''
+    # Patch shebangs of generated build scripts
+    patchShebangs filter
+  '';
+
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+
+  meta = with lib; {
+    description = "OpenPrinting Braille Printer Application";
+    homepage = "https://github.com/OpenPrinting/braille-printer-app";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
