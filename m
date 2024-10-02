From: "pkharvey" <kayharvey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] qrq: init at 0.3.5
Date: Wed, 02 Oct 2024 14:48:19 +0000
Message-ID: <345945.patch.7d3dae09263c@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/7d3dae09263c8ff09ea1eac3fda4b234e641ae5d
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/qr/qrq/package.nix | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrq/package.nix

diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
new file mode 100644
index 000000000000..47113716ab8e
--- /dev/null
+++ b/pkgs/by-name/qr/qrq/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  pulseaudio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qrq";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "dj1yfk";
+    repo = "qrq";
+    rev = "qrq-${version}";
+    hash = "sha256-uuETGbv5qm0Z+45+kK66SBHhQ0Puu6I5z+TWIh3iR2g=";
+  };
+
+  buildInputs = [
+    ncurses
+    pulseaudio
+  ];
+
+  makeFlags = [
+    "BUILD_INFO=nix"
+    "DESTDIR=${builtins.placeholder "out"}"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/qrq.c \
+      --replace-fail '[80]' '[4000]' \
+      --replace-fail '80,' '4000,'
+  '';
+
+  meta = {
+    description = "High Speed Morse trainer - mirror of https://git.fkurz.net/dj1yfk/qrq";
+    homepage = "https://github.com/dj1yfk/qrq";
+    changelog = "https://github.com/dj1yfk/qrq/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ pkharvey ];
+    mainProgram = "qrq";
+    platforms = lib.platforms.all;
+  };
+}
