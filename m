From: "Danylo Kondratiev" <knightpp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] guile-srfi-180: init at unstable-2023-06-04
Date: Mon, 21 Apr 2025 20:59:24 +0000
Message-ID: <400634.patch.d866ea1feb87@nixpkgs.nixlore.dev>
In-Reply-To: <400634@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634/commits/d866ea1feb87b07641a38be7510564cc9658e94c
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-srfi-180/package.nix | 64 ++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-srfi-180/package.nix

diff --git a/pkgs/by-name/gu/guile-srfi-180/package.nix b/pkgs/by-name/gu/guile-srfi-180/package.nix
new file mode 100644
index 000000000000..fc38e935bfbf
--- /dev/null
+++ b/pkgs/by-name/gu/guile-srfi-180/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  guile,
+  guile-irregex,
+}:
+stdenv.mkDerivation {
+  pname = "guile-srfi-180";
+  version = "0-unstable-2023-06-04";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "rgherdt";
+    repo = "srfi";
+    rev = "e598c28eb78e9c3e44f5c3c3d997ef28abb6f32e";
+    hash = "sha256-kvM2v/nDou0zee4+qcO5yN2vXt2y3RUnmKA5S9iKFE0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile
+  ];
+
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    guile-irregex
+  ];
+
+  preConfigure = ''
+    export GUILE_AUTO_COMPILE=0
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    site_dir="$out/share/guile/site/3.0"
+    lib_dir="$out/lib/guile/3.0/site-ccache"
+
+    export GUILE_LOAD_PATH=.:$site_dir:...:$GUILE_LOAD_PATH
+    export GUILE_LOAD_COMPILED_PATH=.:$lib_dir:...:$GUILE_LOAD_COMPILED_PATH
+
+    mkdir -p $site_dir/srfi
+    cp $src/srfi/srfi-180.scm $site_dir/srfi
+    cp -R $src/srfi/srfi-180/ $site_dir/srfi
+    cp -R $src/srfi/180/ $site_dir/srfi
+    guild compile -x "sld" --r7rs $site_dir/srfi/srfi-180/helpers.sld -o $lib_dir/srfi/srfi-180/helpers.go
+    guild compile --r7rs $site_dir/srfi/srfi-180.scm -o $lib_dir/srfi/srfi-180.go
+
+    runHook postBuild
+  '';
+
+  meta = {
+    description = "Scheme SRFI-180 implementations in portable R7RS scheme";
+    homepage = "https://codeberg.org/rgherdt/srfi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knightpp ];
+    platforms = guile.meta.platforms;
+  };
+}
