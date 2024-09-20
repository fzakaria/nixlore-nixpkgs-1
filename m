From: "Corbin Wunderlich" <corbin@wcopy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] materia-theme-transparent: init at 20210322
Date: Fri, 20 Sep 2024 21:46:53 +0000
Message-ID: <343362.patch.f5489e50c0bc@nixpkgs.nixlore.dev>
In-Reply-To: <343362@nixpkgs.nixlore.dev>
References: <343362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343362/commits/f5489e50c0bc0cb783732ec4a77e10d0505ef668
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../materia-theme-transparent/default.nix     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/data/themes/materia-theme-transparent/default.nix

diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
new file mode 100644
index 000000000000..90d5547cf70e
--- /dev/null
+++ b/pkgs/data/themes/materia-theme-transparent/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, sassc, gnome-shell, gnome-themes-extra, gtk-engine-murrine, gdk-pixbuf, librsvg }:
+stdenv.mkDerivation rec {
+  pname = "materia-theme-transparent";
+  version = "20210322";
+
+  src = fetchFromGitHub {
+    owner = "ckissane";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";
+  };
+
+  nativeBuildInputs = [ meson ninja sassc ];
+
+  buildInputs = [ gnome-themes-extra gdk-pixbuf librsvg ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  mesonFlags = [ "-Dgnome_shell_version=${lib.versions.majorMinor gnome-shell.version}" ];
+
+  meta = with lib; {
+    description = "Materia Transparent is a Material Design theme for GNOME/GTK based desktop environments.";
+    homepage = "https://github.com/ckissane/materia-theme-transparent";
+    license = licenses.gpl2Only;
+    platforms = platforms.all;
+    maintainers = [ maintainers.corbinwunderlich ];
+  };
+}
