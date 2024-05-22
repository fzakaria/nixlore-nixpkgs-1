From: "OulipianSummer" <benbow.drew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] everforest-gtk-theme: add everforest gtk theme
Date: Wed, 22 May 2024 19:08:23 +0000
Message-ID: <313761.patch.ac933cd75b4d@nixpkgs.nixlore.dev>
In-Reply-To: <313761@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761/commits/ac933cd75b4df5d9617c535b6464d4bf6b10fae0
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/everforest-gtk-theme/default.nix   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/data/themes/everforest-gtk-theme/default.nix

diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
new file mode 100644
index 000000000000..811e2738ca6f
--- /dev/null
+++ b/pkgs/data/themes/everforest-gtk-theme/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  pname = "Everforest-GTK-Theme";
+  version = "1.0";
+
+  src = fetchurl {
+    url = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/archive/refs/heads/master.tar.gz";
+    sha256 = "2gmSMW/yUdinvZ/Jaw6GyfEL/CBqYKtw0QrYWy9KrL0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/themes
+    rm -rf README.md LICENSE icons extra
+    cp -r themes/* $out/share/themes/
+  '';
+
+  meta = with lib; {
+    description = "Everforest theme for GTK based desktop environments";
+    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+  };
+}
