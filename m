From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azote: init at 1.12.9
Date: Tue, 28 May 2024 22:29:51 +0000
Message-ID: <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
In-Reply-To: <315453@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453/commits/ee7d4a595b76b6383c361d617529d3f1130a90c2
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/az/azote/package.nix | 125 ++++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/az/azote/package.nix

diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
new file mode 100644
index 000000000000..3edd2325af61
--- /dev/null
+++ b/pkgs/by-name/az/azote/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  fetchFromGitHub,
+  gobject-introspection,
+  gtk3,
+  libappindicator-gtk3,
+  nix-update-script,
+  python3,
+  python3Packages,
+  wrapGAppsHook3,
+
+  # runtime
+  bash,
+  findutils,
+  gawk,
+  imagemagick,
+  procps,
+
+  # wayland
+  waylandSupport ? true,
+  sway,
+  swaybg,
+  wlr-randr,
+  grim,
+  slurp,
+
+  # x11
+  x11Support ? true,
+  feh,
+  maim,
+  slop,
+  xorg,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "azote";
+  version = "1.12.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "azote";
+    rev = "v${version}";
+    hash = "sha256-ffymC1pxR6v6Qn0n9W3vENh4IGHZk1WNQog+ohuNI68=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    python3.pkgs.setuptools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libappindicator-gtk3
+  ];
+
+  postPatch =
+    # FIXME: not replacing full lines due to escaping issues
+    lib.optionalString waylandSupport ''
+      substituteInPlace ./azote/main.py \
+        --replace-fail \
+          "batch_content = ['#!/usr/bin/env bash', 'pkill swaybg']" \
+          "batch_content = ['#!/usr/bin/env bash', '${lib.getExe' procps "pkill"} swaybg']" \
+        --replace-fail \
+          "swaybg -o" \
+          "${lib.getExe swaybg} -o"
+    ''
+    + lib.optionalString x11Support ''
+      substituteInPlace ./azote/main.py \
+        --replace-fail \
+          "command = \"feh --bg-{}\".format(mode)" \
+          "command = \"${lib.getExe feh} --bg-{}\".format(mode)"
+    '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : ${
+        python3.pkgs.makePythonPath (
+          with python3.pkgs;
+          [
+            pygobject3
+            pillow
+            send2trash
+          ]
+        )
+      } \
+      --prefix PATH : "${
+        lib.makeBinPath (
+          [
+            bash
+            findutils
+            gawk
+            imagemagick
+            procps
+          ]
+          ++ lib.optionals waylandSupport [
+            sway
+            swaybg
+            wlr-randr
+            grim
+            slurp
+          ]
+          ++ lib.optionals x11Support [
+            feh
+            maim
+            slop
+            xorg.xrandr
+          ]
+        )
+      }"
+    )
+  '';
+
+  pythonImportsCheck = [ "azote" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wallpaper manager for wlroots-based compositors and some other WMs";
+    homepage = "https://github.com/nwg-piotr/azote";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+    mainProgram = "azote";
+  };
+}
