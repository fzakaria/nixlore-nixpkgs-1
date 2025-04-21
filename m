From: "Danylo Kondratiev" <knightpp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] guile-srfi-145: init at unstable-2023-06-04
Date: Mon, 21 Apr 2025 20:59:23 +0000
Message-ID: <400634.patch.0411fb2bb942@nixpkgs.nixlore.dev>
In-Reply-To: <400634@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634/commits/0411fb2bb9429a9079d5bd59304b928d135e14f3
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-srfi-145/package.nix | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-srfi-145/package.nix

diff --git a/pkgs/by-name/gu/guile-srfi-145/package.nix b/pkgs/by-name/gu/guile-srfi-145/package.nix
new file mode 100644
index 000000000000..c3c57783d6cb
--- /dev/null
+++ b/pkgs/by-name/gu/guile-srfi-145/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  guile,
+  guile-irregex,
+}:
+stdenv.mkDerivation {
+  pname = "guile-srfi-145";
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
+    cp $src/srfi/srfi-145.scm $site_dir/srfi/
+    guild compile --r7rs $site_dir/srfi/srfi-145.scm -o $lib_dir/srfi/srfi-145.go
+
+    runHook postBuild
+  '';
+
+  meta = {
+    description = "Scheme SRFI-145 implementations in portable R7RS scheme";
+    homepage = "https://codeberg.org/rgherdt/srfi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knightpp ];
+    platforms = guile.meta.platforms;
+  };
+}
