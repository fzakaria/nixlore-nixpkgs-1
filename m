From: "lucastso10" <lucastso10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tanglet: init at 1.6.5
Date: Fri, 23 Aug 2024 03:32:48 +0000
Message-ID: <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
In-Reply-To: <336681@nixpkgs.nixlore.dev>
References: <336681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336681/commits/75472e4aed4179c8efa9b7cf9f248c9fd5865728
X-GitHub-Login: lucastso10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangle/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangle/package.nix

diff --git a/pkgs/by-name/ta/tangle/package.nix b/pkgs/by-name/ta/tangle/package.nix
new file mode 100644
index 000000000000..1d365c81a318
--- /dev/null
+++ b/pkgs/by-name/ta/tangle/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  fetchurl,
+  # Build depends
+  cmake,
+  qt6,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tanglet";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "gottcode";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-xhFxH6yBKZwI5+5BX5F4H325h2V7hOLe7UocUMcrQAo=";
+  };
+
+  buildInputs = [
+    cmake
+    qt6.full
+    zlib
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = "Tanglet";
+    comment = "Single player word finding game based on Boggle";
+    exec = "tanglet";
+    icon = fetchurl {
+      url = "https://github.com/gottcode/tanglet/raw/v${version}/icons/hicolor/64x64/apps/tanglet.png";
+      hash = "sha256-K3mL/GXWKfBU0jV59P3/h6BIojICG85iltv4nrrlEq4=";
+    };
+    categories = [ "Game" ];
+  };
+
+  meta = with lib; {
+    description = "Single player word finding game based on Boggle";
+    mainProgram = "tanglet";
+    longDescription = ''
+      Tanglet is a single player word finding game based on Boggle. The object
+      of the game is to list as many words as you can before the time runs out.
+      There are several timer modes that determine how much time you start with,
+      and if you get extra time when you find a word.
+    '';
+    homepage = "https://gottcode.org/tanglet/";
+    license = [ licenses.gpl3Only ];
+    maintainers = [ maintainers.lucastso10 ];
+    platforms = platforms.linux;
+  };
+}
