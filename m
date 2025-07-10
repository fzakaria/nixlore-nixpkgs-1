From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.holo-layer: init at 0-unstable-2025-06-13
Date: Thu, 10 Jul 2025 05:48:30 +0000
Message-ID: <423955.patch.eea745243639@nixpkgs.nixlore.dev>
In-Reply-To: <423955@nixpkgs.nixlore.dev>
References: <423955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423955/commits/eea74524363926de9e39cc67277f5eb536e9effe
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/holo-layer/package.nix    | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/package.nix
new file mode 100644
index 000000000000..1a71df35daa9
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/package.nix
@@ -0,0 +1,74 @@
+{
+  # Basic
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  # Python dependency
+  python3,
+  # Emacs dependencies
+  markdown-mode,
+  posframe,
+  # Updater
+  unstableGitUpdater,
+}:
+
+let
+
+  pythonPkgs =
+    ps: with ps; [
+      epc
+      inflect
+      pyqt6
+      pyqt6-sip
+      sexpdata
+      six
+      xlib
+    ];
+  pythonEnv = python3.withPackages pythonPkgs;
+
+in
+
+melpaBuild {
+
+  pname = "holo-layer";
+  version = "0-unstable-2025-06-13";
+
+  src = fetchFromGitHub {
+    owner = "manateelazycat";
+    repo = "holo-layer";
+    rev = "464b6996268a81fa3b524ced02a60fcc266f8965";
+    hash = "sha256-uTxfnhtDybWx+Na4fj5TJuZh+tKoNuSZ03IR9ErvI7s=";
+  };
+
+  packageRequires = [
+    markdown-mode
+    posframe
+  ];
+
+  postPatch = ''
+    substituteInPlace holo-layer.el \
+      --replace-fail "\"python3\"" \
+                     "\"${pythonEnv.interpreter}\""
+  '';
+
+  files = ''
+    ("*.el"
+     "*.py"
+     "icon_cache"
+     "plugin"
+     "resources"
+     "swaymsg-treefetch")
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Display and animation extension for Emacs";
+    homepage = "https://github.com/manateelazycat/holo-layer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+}
