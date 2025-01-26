From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-pages-l10n: init at 4.25.1
Date: Sun, 26 Jan 2025 17:32:55 +0000
Message-ID: <377047.patch.bf0b01baf6c1@nixpkgs.nixlore.dev>
In-Reply-To: <377047@nixpkgs.nixlore.dev>
References: <377047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377047/commits/bf0b01baf6c168645d086df1fe8704ebe15b1b3a
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages-l10n/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ma/man-pages-l10n/package.nix

diff --git a/pkgs/by-name/ma/man-pages-l10n/package.nix b/pkgs/by-name/ma/man-pages-l10n/package.nix
new file mode 100644
index 000000000000..2d430660ff22
--- /dev/null
+++ b/pkgs/by-name/ma/man-pages-l10n/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  po4a,
+  gettext,
+  perl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "man-pages-l10n";
+  version = "4.25.1";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "manpages-l10n-team";
+    repo = "manpages-l10n";
+    rev = version;
+    hash = "sha256-+l7jTyze9bbU0A1DUztljbnVgsqPdMkQ2Xb2De0k8J0=";
+  };
+
+  nativeBuildInputs = [
+    po4a
+    gettext
+    perl
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  meta = {
+    description = "Translations of man pages";
+    homepage = "https://manpages-l10n-team.pages.debian.net/manpages-l10n/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ malte-v ];
+    # if a package comes with its own man page translation, prefer it
+    priority = 30;
+  };
+}
