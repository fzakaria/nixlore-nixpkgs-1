From: "oxcl" <oxcl@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add gruvbox-material-gtk
Date: Wed, 31 Jan 2024 10:13:23 +0000
Message-ID: <285244.patch.73f8fbd8e8ab@nixpkgs.nixlore.dev>
In-Reply-To: <285244@nixpkgs.nixlore.dev>
References: <285244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285244/commits/73f8fbd8e8abc5dbbd4bb8770adc4f754482daf4
X-GitHub-Login: oxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/gruvbox-material-gtk/default.nix   | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/data/themes/gruvbox-material-gtk/default.nix

diff --git a/pkgs/data/themes/gruvbox-material-gtk/default.nix b/pkgs/data/themes/gruvbox-material-gtk/default.nix
new file mode 100644
index 000000000000..84815e41ffe7
--- /dev/null
+++ b/pkgs/data/themes/gruvbox-material-gtk/default.nix
@@ -0,0 +1,30 @@
+{lib, stdenv, fetchFromGitHub, gtk-engine-murrine }: 
+
+stdenv.mkDerivation rec {
+  name = "gruvbox-material-gtk";
+
+  src = fetchFromGitHub {
+    owner = "TheGreatMcPain";
+    repo = "gruvbox-material-gtk";
+    rev = "a1295d8bcd4dfbd0cd6793d7b1583b442438ed89";
+    hash = "sha256-VumO8F4ZrFI6GZU1XXaw4MCnP+Nla1rVS3uuSUzpl9E=";
+  };
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes
+    cp -r themes/* $out/share/themes
+    mkdir -p $out/share/icons
+    cp -r icons/* $out/share/icons
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Gruvbox Material for GTK, Gnome, Cinnamon, XFCE, Unity, Plank and Icons";
+    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
