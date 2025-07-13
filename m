From: "Rajas Paranjpe" <52586855+ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 16:08:57 +0000
Message-ID: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
In-Reply-To: <424852@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852/commits/de755158d93db8a797576b6adeb6d98980e2d594
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a Rollo X1038 printer.

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>

Update hash and add homepage link

Update pkgs/by-name/ro/rollo-x1038/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ro/rollo-x1038/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ro/rollo-x1038/package.nix

diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
new file mode 100644
index 000000000000..2d8035e37175
--- /dev/null
+++ b/pkgs/by-name/ro/rollo-x1038/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  cups,
+  lib,
+  fetchzip,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rollo-x1038";
+  version = "1.8.4";
+  src = fetchzip {
+    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-${finalAttrs.version}.tar.gz";
+    hash = "sha256-BJ6yj59MiLMfbEkf+Ud4ypDWgskxjrXHJCfZIrlpDXU=";
+  };
+  nativeBuildInputs = [
+    pkg-config
+    cups
+  ];
+  buildInputs = [
+    cups
+  ];
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+  meta = {
+    description = "CUPS Linux drivers for the Rollo X1038 thermal label printer";
+    downloadPage = "https://www.rollo.com/driver-linux/";
+    homepage = "https://www.rollo.com/product/rollo-printer/";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ChocolateLoverRaj ];
+    license = lib.licenses.gpl3Only;
+  };
+})
