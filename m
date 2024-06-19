From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hydra-menu: init at 0-unstable-2024-06-18
Date: Wed, 19 Jun 2024 02:09:16 +0000
Message-ID: <320916.patch.ffba39f7b111@nixpkgs.nixlore.dev>
In-Reply-To: <320916@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916/commits/ffba39f7b1114d50ee77664dc626226b904d3205
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-menu/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-menu/package.nix

diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
new file mode 100644
index 000000000000..e1b72a11ace8
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-menu/package.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  name = "hydra-menu";
+  version = "0-unstable-2024-06-18";
+
+  src = fetchFromGitHub {
+    owner = "emad-elsaid";
+    repo = "hydra";
+    rev = "92d59e3a440eb9ebe098551ba972c894b1601f7f";
+    sha256 = "dSwxIiFqfNp5OhTWl1OCc1XYgMG3pqYfXtQM7thvGOQ=";
+  };
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "prefix="
+  ];
+
+  meta = with lib; {
+    description = "A C implementation of Emacs Hydra to be used in the terminal.";
+    homepage = "https://hydra.emadelsaid.com/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ edrex ];
+  };
+}
