From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-panel-profiles: init at 1.1
Date: Fri, 27 Dec 2024 22:38:30 +0000
Message-ID: <368665.patch.eeb060be62ee@nixpkgs.nixlore.dev>
In-Reply-To: <368665@nixpkgs.nixlore.dev>
References: <368665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368665/commits/eeb060be62ee3fe08dfc82615b8424808e0c8288
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 .../lx/lxqt-panel-profiles/package.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxqt-panel-profiles/package.nix

diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
new file mode 100644
index 000000000000..d87630bddf16
--- /dev/null
+++ b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  python3Packages,
+  qt6,
+  bash,
+}:
+let
+  pythonWithPyqt6 = python3Packages.python.withPackages (ps: [
+    ps.pyqt6
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "lxqt-panel-profiles";
+  version = "1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "MrReplikant";
+    repo = "lxqt-panel-profiles";
+    rev = version;
+    hash = "sha256-YGjgTLodVTtDzP/SOEg+Ehf1LYggTnG1H1rN5m1jaNM=";
+  };
+
+  postPatch = ''
+    # after copying the layouts folder from the nix store
+    # add write permissions to the folder, so saving profiles works
+    substituteInPlace usr/bin/lxqt-panel-profiles \
+    --replace-fail 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles' 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles; chmod -R u+w,g+w $XDG_DATA_HOME/lxqt-panel-profiles;'
+
+    substituteInPlace usr/bin/lxqt-panel-profiles \
+    --replace-fail "/bin/bash" "${bash}/bin/bash" \
+    --replace-fail "/usr/share/" "$out/usr/share/" \
+    --replace-fail "python3" "${pythonWithPyqt6}/bin/python"
+
+    substituteInPlace usr/share/lxqt-panel-profiles/lxqt-panel-profiles.py \
+    --replace-fail "qdbus" "${qt6.qttools}/bin/qdbus"
+  '';
+
+  installPhase = ''
+    mkdir $out
+    mv usr $out/usr
+  '';
+
+  meta = {
+    description = "";
+    homepage = "https://codeberg.org/MrReplikant/lxqt-panel-profiles/";
+    changelog = "https://codeberg.org/MrReplikant/lxqt-panel-profiles/releases/tag/${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ linuxissuper ];
+    mainProgram = "lxqt-panel-profiles";
+    platforms = lib.platforms.linux;
+  };
+}
