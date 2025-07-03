From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] copyparty: init at 1.18.0
Date: Thu, 03 Jul 2025 15:38:24 +0000
Message-ID: <422127.patch.f5e7bb605bf3@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/f5e7bb605bf371aa151eaee6c4462611dda6d7f6
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 73 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  6 +++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/co/copyparty/package.nix

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
new file mode 100644
index 000000000000..b08c8f2c618b
--- /dev/null
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  python3Packages,
+  edition ? "ac",
+  fetchFromGitHub,
+}:
+
+let
+  editions = {
+    "min" = 0;
+    "im" = 1;
+    "ac" = 2;
+    "iv" = 3;
+    "dj" = 4;
+  };
+in
+
+#assert (editions ? edition);
+
+let
+  # ensure edition is valid
+  selectedEdition = editions.${edition};
+  minEd = ed: selectedEdition >= editions.${edition};
+  optionalsEd = ed: v: lib.optionals (minEd ed) v;
+
+/*
+
+* [`min`](https://hub.docker.com/r/copyparty/min) (57 MiB, 20 gz) is just copyparty itself
+* [`im`](https://hub.docker.com/r/copyparty/im) (70 MiB, 25 gz) can thumbnail images with pillow, parse media files with mutagen
+* [`ac` (163 MiB, 56 gz)](https://hub.docker.com/r/copyparty/ac) is `im` plus ffmpeg for video/audio thumbs + audio transcoding + better tags
+* [`iv`](https://hub.docker.com/r/copyparty/iv) (211 MiB, 73 gz) is `ac` plus vips for faster heif / avic / jxl thumbnails
+* [`dj`](https://hub.docker.com/r/copyparty/dj) (309 MiB, 104 gz) is `iv` plus beatroot/keyfinder to detect musical keys and bpm
+
+[`ac` is recommended](https://hub.docker.com/r/copyparty/ac) since the additional features available in `iv` and `dj` are rarely useful
+
+*/
+
+in
+
+python3Packages.buildPythonApplication rec {
+  pname = "copyparty";
+  version = "1.18.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "9001";
+    repo = "copyparty";
+    rev = "v1.18.0";
+    hash = "sha256-uxhSQR+QjzmtagWLTeVcGgv2l1R5/y3juUr1aftHwL8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; ([
+    jinja2
+  ] ++ (optionalsEd "ac" [
+    argon2-cffi
+    pyzmq
+    pillow
+  ]));
+
+  meta = {
+    description = "turn almost any device into a file server";
+    homepage = "https://github.com/9001/copyparty";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mkg20001
+    ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74cd2dd5122..fc69aaa0e8aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11921,6 +11921,12 @@ with pkgs;
 
   confclerk = libsForQt5.callPackage ../applications/misc/confclerk { };
 
+  copyparty-min = copyparty.override { edition = "min"; };
+  copyparty-im = copyparty.override { edition = "im"; };
+  copyparty-ac = copyparty.override { edition = "ac"; };
+  copyparty-iv = copyparty.override { edition = "iv"; };
+  copyparty-dj = copyparty.override { edition = "dj"; };
+
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
 
   cpeditor = libsForQt5.callPackage ../applications/editors/cpeditor { };
