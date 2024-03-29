From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corewars: init at 0.9.13
Date: Fri, 29 Mar 2024 18:28:49 +0000
Message-ID: <300052.patch.3bebe21e89ad@nixpkgs.nixlore.dev>
In-Reply-To: <300052@nixpkgs.nixlore.dev>
References: <300052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300052/commits/3bebe21e89adf10ecf686b7a320f8a0e54a863dd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corewars/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/co/corewars/package.nix

diff --git a/pkgs/by-name/co/corewars/package.nix b/pkgs/by-name/co/corewars/package.nix
new file mode 100644
index 000000000000..ff162c4a7500
--- /dev/null
+++ b/pkgs/by-name/co/corewars/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk2,
+}:
+
+let
+  gtk2-support-patch = fetchurl {
+    url = "https://sourceforge.net/p/corewars/patches/_discuss/thread/947a192c/b4cd/attachment/corewars-gtk2.patch.gz";
+    hash = "sha256-nSaXUjRO+ckT5X8EycXUf3iMWFdV2+MFCrq1DQVzizA=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "corewars";
+  version = "0.9.13";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/corewars/corewars-${finalAttrs.version}.tar.gz";
+    hash = "sha256-I5V+Yg47vuJlw+uHh1LK9dQYZCjjYa95ozc6aYAQ9uI=";
+  };
+
+  postPatch = ''
+    zcat ${gtk2-support-patch} | patch -Np1
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ gtk2 ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-fcommon" # for GCC 10 and above
+    "-lm" # fix: error adding symbols: DSO missing from command line
+    "-Wno-deprecated-declarations"
+  ];
+
+  meta = {
+    description = "A simulation game where programs try to crash each other";
+    homepage = "http://corewars.org";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "corewars";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.linux;
+  };
+})
