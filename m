From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nip4: init at 9.2.3
Date: Fri, 04 Dec 2026 12:21:27 +0000
Message-ID: <597477.patch.c93705f722e9@nixpkgs.nixlore.dev>
In-Reply-To: <597477@nixpkgs.nixlore.dev>
References: <597477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597477/commits/c93705f722e9d9e13d9e0fbc089c56397ffa01d5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204122127.LyJAwrIqtoNOwuRvVFBgXLSYTWqsGL14SLjWogaw8oU@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ni/nip4/package.nix | 130 +++++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ni/nip4/package.nix

diff --git a/pkgs/by-name/ni/nip4/package.nix b/pkgs/by-name/ni/nip4/package.nix
new file mode 100644
index 000000000000..9308aca4897d
--- /dev/null
+++ b/pkgs/by-name/ni/nip4/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  glib,
+  gsl,
+  gtk4,
+  libxml2,
+  vips,
+
+  bison,
+  flex,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook4,
+
+  imagemagick,
+
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nip4";
+  version = "9.2.3";
+
+  src = fetchFromGitHub {
+    owner = "libvips";
+    repo = "nip4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-29QloPzg3OiPf+6d0IkYgcOhW7MKle3G6dU98H+fhVM=";
+  };
+
+  postPatch = ''
+    patchShebangs meson_post_install.py test/test_cli.sh
+    for f in share/nip4/data/examples/*/*.ws; do
+      substituteInPlace "$f" \
+        --replace-quiet '$HOME/GIT/nip2/share/nip2' '$VIPSHOME/share/nip4'
+    done
+    for f in test/test_cli.ws test/workspaces/*.ws; do
+      substituteInPlace "$f" \
+        --replace-quiet "/home/john/GIT/nip4" "$PWD" \
+        --replace-quiet '$HOME/GIT/nip4' "$PWD" \
+        --replace-quiet "/home/john/vips/share/nip4" "$PWD/share/nip4"
+    done
+    # Allow 1-LSB rounding difference through LabQ quantization with lcms2 2.19.1
+    substituteInPlace test/workspaces/test_colour.ws --replace-fail \
+      'if max (abs (F1 - F8)) &gt; 0 then error' \
+      'if max (abs (F1 - F8)) &gt; 1 then error'
+    # Avoid TOCTOU race when parallel test processes initialize $HOME/.nip4-*
+    substituteInPlace src/main.c \
+      --replace-fail \
+        'if (!mkdirf("%s/%s", get_savedir(), dir))' \
+        'if (!mkdirf("%s/%s", get_savedir(), dir) && !existsf("%s/%s", get_savedir(), dir))'
+    # Upstream defaults to 2 MB, which overflows on aarch64-darwin tests (main stack is 8 MB)
+    substituteInPlace src/main.c \
+      --replace-fail \
+        '(char *) main_c_stack_base - (char *) &x > 2000000' \
+        '(char *) main_c_stack_base - (char *) &x > 4000000'
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  mesonBuildType = "release";
+
+  nativeBuildInputs = [
+    bison
+    flex
+    glib
+    libxml2 # xmllint for xml-stripblanks in gresources
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gsl
+    gtk4
+    libxml2
+    vips
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    imagemagick
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export VIPSHOME="$(realpath ..)"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set VIPSHOME "$out"
+      --suffix PATH : "${lib.makeBinPath [ imagemagick ]}"
+    )
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/libvips/nip4/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Graphical user interface for VIPS image processing system";
+    homepage = "https://github.com/libvips/nip4";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "nip4";
+    platforms = lib.platforms.unix;
+    teams = with lib.teams; [ ngi ];
+  };
+})
