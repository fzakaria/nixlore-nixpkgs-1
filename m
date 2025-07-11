From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nfy-sh: move to by-name
Date: Fri, 11 Jul 2025 07:49:11 +0000
Message-ID: <424251.patch.d0d653168f43@nixpkgs.nixlore.dev>
In-Reply-To: <424251@nixpkgs.nixlore.dev>
References: <424251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424251/commits/d0d653168f438f609470bf5754b1caf19838a6f3
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 82 +++++++++++++++++++++++++++++
 pkgs/by-name/nt/ntfy-sh/update.sh   | 22 ++++++++
 pkgs/tools/misc/ntfy-sh/default.nix | 82 -----------------------------
 pkgs/tools/misc/ntfy-sh/update.sh   | 22 --------
 pkgs/top-level/all-packages.nix     |  2 -
 5 files changed, 104 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/by-name/nt/ntfy-sh/package.nix
 create mode 100755 pkgs/by-name/nt/ntfy-sh/update.sh
 delete mode 100644 pkgs/tools/misc/ntfy-sh/default.nix
 delete mode 100755 pkgs/tools/misc/ntfy-sh/update.sh

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
new file mode 100644
index 000000000000..64bdf4261663
--- /dev/null
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nixosTests,
+  debianutils,
+  mkdocs,
+  python3,
+  python3Packages,
+}:
+
+buildGoModule rec {
+  pname = "ntfy-sh";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "binwiederhier";
+    repo = "ntfy";
+    tag = "v${version}";
+    hash = "sha256-D4wLIGVItH5lZlfmgd2+QsqB4PHlyX4ORpwT1NGdV60=";
+  };
+
+  vendorHash = "sha256-7+nvkyLcdQZ/B4Lly4ygcOGxSLkXXqCqu7xvCB4+8Wo=";
+
+  ui = buildNpmPackage {
+    inherit src version;
+    pname = "ntfy-sh-ui";
+    npmDepsHash = "sha256-oiOv4d+Gxk43gUAZXrTpcsfuEEpGyJMYS19ZRHf9oF8=";
+
+    prePatch = ''
+      cd web/
+    '';
+
+    installPhase = ''
+      mv build/index.html build/app.html
+      rm build/config.js
+      mkdir -p $out
+      mv build/ $out/site
+    '';
+  };
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  nativeBuildInputs = [
+    debianutils
+    mkdocs
+    python3
+    python3Packages.mkdocs-material
+    python3Packages.mkdocs-minify-plugin
+  ];
+
+  postPatch = ''
+    sed -i 's# /bin/echo# echo#' Makefile
+  '';
+
+  preBuild = ''
+    cp -r ${ui}/site/ server/
+    make docs-build
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.ntfy-sh = nixosTests.ntfy-sh;
+  };
+
+  meta = with lib; {
+    description = "Send push notifications to your phone or desktop via PUT/POST";
+    homepage = "https://ntfy.sh";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      arjan-s
+      fpletz
+    ];
+  };
+}
diff --git a/pkgs/by-name/nt/ntfy-sh/update.sh b/pkgs/by-name/nt/ntfy-sh/update.sh
new file mode 100755
index 000000000000..748c4df65427
--- /dev/null
+++ b/pkgs/by-name/nt/ntfy-sh/update.sh
@@ -0,0 +1,22 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p gnugrep gnused coreutils curl wget jq nix-update prefetch-npm-deps nodejs
+
+set -euo pipefail
+pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+version=$(curl -s "https://api.github.com/repos/binwiederhier/ntfy/tags" | jq -r .[0].name | grep -oP "^v\K.*")
+url="https://raw.githubusercontent.com/binwiederhier/ntfy/v$version/"
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+rm -f package-lock.json
+wget "$url/web/package-lock.json"
+npm_hash=$(prefetch-npm-deps package-lock.json)
+sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' default.nix
+rm -f package-lock.json
+
+popd
+nix-update ntfy-sh --version $version
diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
deleted file mode 100644
index 64bdf4261663..000000000000
--- a/pkgs/tools/misc/ntfy-sh/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  buildNpmPackage,
-  nixosTests,
-  debianutils,
-  mkdocs,
-  python3,
-  python3Packages,
-}:
-
-buildGoModule rec {
-  pname = "ntfy-sh";
-  version = "2.13.0";
-
-  src = fetchFromGitHub {
-    owner = "binwiederhier";
-    repo = "ntfy";
-    tag = "v${version}";
-    hash = "sha256-D4wLIGVItH5lZlfmgd2+QsqB4PHlyX4ORpwT1NGdV60=";
-  };
-
-  vendorHash = "sha256-7+nvkyLcdQZ/B4Lly4ygcOGxSLkXXqCqu7xvCB4+8Wo=";
-
-  ui = buildNpmPackage {
-    inherit src version;
-    pname = "ntfy-sh-ui";
-    npmDepsHash = "sha256-oiOv4d+Gxk43gUAZXrTpcsfuEEpGyJMYS19ZRHf9oF8=";
-
-    prePatch = ''
-      cd web/
-    '';
-
-    installPhase = ''
-      mv build/index.html build/app.html
-      rm build/config.js
-      mkdir -p $out
-      mv build/ $out/site
-    '';
-  };
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  nativeBuildInputs = [
-    debianutils
-    mkdocs
-    python3
-    python3Packages.mkdocs-material
-    python3Packages.mkdocs-minify-plugin
-  ];
-
-  postPatch = ''
-    sed -i 's# /bin/echo# echo#' Makefile
-  '';
-
-  preBuild = ''
-    cp -r ${ui}/site/ server/
-    make docs-build
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests.ntfy-sh = nixosTests.ntfy-sh;
-  };
-
-  meta = with lib; {
-    description = "Send push notifications to your phone or desktop via PUT/POST";
-    homepage = "https://ntfy.sh";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      arjan-s
-      fpletz
-    ];
-  };
-}
diff --git a/pkgs/tools/misc/ntfy-sh/update.sh b/pkgs/tools/misc/ntfy-sh/update.sh
deleted file mode 100755
index 748c4df65427..000000000000
--- a/pkgs/tools/misc/ntfy-sh/update.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p gnugrep gnused coreutils curl wget jq nix-update prefetch-npm-deps nodejs
-
-set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
-
-version=$(curl -s "https://api.github.com/repos/binwiederhier/ntfy/tags" | jq -r .[0].name | grep -oP "^v\K.*")
-url="https://raw.githubusercontent.com/binwiederhier/ntfy/v$version/"
-
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
-    echo "Already up to date!"
-    exit 0
-fi
-
-rm -f package-lock.json
-wget "$url/web/package-lock.json"
-npm_hash=$(prefetch-npm-deps package-lock.json)
-sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' default.nix
-rm -f package-lock.json
-
-popd
-nix-update ntfy-sh --version $version
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 367d22a2779a..5d2d424d3199 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3874,8 +3874,6 @@ with pkgs;
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
-  ntfy-sh = callPackage ../tools/misc/ntfy-sh { };
-
   nvfancontrol = callPackage ../tools/misc/nvfancontrol {
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
