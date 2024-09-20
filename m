From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] materia-theme-transparent: init at 0-unstable-2021-03-22
Date: Fri, 20 Sep 2024 22:14:43 +0000
Message-ID: <343373.patch.f246eac4dd49@nixpkgs.nixlore.dev>
In-Reply-To: <343373@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373/commits/f246eac4dd49ba6e1335ea80d8a1c29ad9105d03
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/materia-theme-transparent/default.nix  | 24 +++++++++++++++++++
 .../ma/materia-theme-transparent/package.nix  | 24 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/materia-theme-transparent/default.nix
 create mode 100644 pkgs/by-name/ma/materia-theme-transparent/package.nix

diff --git a/pkgs/by-name/ma/materia-theme-transparent/default.nix b/pkgs/by-name/ma/materia-theme-transparent/default.nix
new file mode 100644
index 000000000000..9eccec1c343b
--- /dev/null
+++ b/pkgs/by-name/ma/materia-theme-transparent/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  materia-theme,
+}:
+materia-theme.overrideAttrs (oldAttrs: rec {
+  pname = "materia-theme-transparent";
+  version = "0-unstable-2021-03-22";
+
+  src = fetchFromGitHub {
+    owner = "ckissane";
+    repo = "materia-theme-transparent";
+    rev = "c5d95bbddd59a717bfc4976737af429a89ba74e0";
+    hash = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";
+  };
+
+  meta = {
+    description = "Transparent Material Design theme for GNOME/GTK based desktop environments";
+    homepage = "https://github.com/ckissane/materia-theme-transparent";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.corbinwunderlich ];
+  };
+})
diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
new file mode 100644
index 000000000000..9eccec1c343b
--- /dev/null
+++ b/pkgs/by-name/ma/materia-theme-transparent/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  materia-theme,
+}:
+materia-theme.overrideAttrs (oldAttrs: rec {
+  pname = "materia-theme-transparent";
+  version = "0-unstable-2021-03-22";
+
+  src = fetchFromGitHub {
+    owner = "ckissane";
+    repo = "materia-theme-transparent";
+    rev = "c5d95bbddd59a717bfc4976737af429a89ba74e0";
+    hash = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";
+  };
+
+  meta = {
+    description = "Transparent Material Design theme for GNOME/GTK based desktop environments";
+    homepage = "https://github.com/ckissane/materia-theme-transparent";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.corbinwunderlich ];
+  };
+})
