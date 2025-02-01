From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwaita-fonts: init at v48.2
Date: Sat, 01 Feb 2025 21:01:29 +0000
Message-ID: <378641.patch.42d5c4966534@nixpkgs.nixlore.dev>
In-Reply-To: <378641@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641/commits/42d5c4966534e768e9db3218a78654da0f908644
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adwaita-fonts/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ad/adwaita-fonts/package.nix

diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
new file mode 100644
index 000000000000..9eb7280d2c0b
--- /dev/null
+++ b/pkgs/by-name/ad/adwaita-fonts/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  meson,
+  ninja,
+  glib,
+  gnome-common,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "adwaita-fonts";
+  version = "48.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "adwaita-fonts";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-rXr4U5k0MUz766F5kVssZfM6Ra/hQOe/HLpGss2aZuo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    glib
+    gnome-common
+  ];
+
+  meta = {
+    description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter";
+    homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.qxrein ];
+  };
+})
