From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artanis: init at 1.2.2
Date: Sat, 08 Mar 2025 03:52:23 +0000
Message-ID: <388124.patch.313625501c29@nixpkgs.nixlore.dev>
In-Reply-To: <388124@nixpkgs.nixlore.dev>
References: <388124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388124/commits/313625501c29a15c66052ff438134974383704c0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ar/artanis/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ar/artanis/package.nix

diff --git a/pkgs/by-name/ar/artanis/package.nix b/pkgs/by-name/ar/artanis/package.nix
new file mode 100644
index 000000000000..8b74f140fee5
--- /dev/null
+++ b/pkgs/by-name/ar/artanis/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  guile,
+  texinfo,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "artanis";
+  version = "1.2.2";
+
+  src = fetchFromGitLab {
+    owner = "hardenedlinux";
+    repo = "artanis";
+    tag = "v${version}";
+    hash = "sha256-exCnQ0YDjRmG4hptwHI++2DLyfivl2JcxvL/xY3E6kw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile
+    pkg-config
+  ];
+
+  buildInputs = [
+    guile
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Fast monolithic Scheme web framework";
+    homepage = "https://artanis.dev/";
+    downloadPage = "https://gitlab.com/hardenedlinux/artanis";
+    license = with lib.licenses; [ gpl3Plus lgpl3Plus];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.all;
+  };
+}
+
