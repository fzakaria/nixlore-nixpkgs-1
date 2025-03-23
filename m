From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ausweiskopie: init at 0.1.4
Date: Sun, 23 Mar 2025 19:43:17 +0000
Message-ID: <392493.patch.ceb02541b6a0@nixpkgs.nixlore.dev>
In-Reply-To: <392493@nixpkgs.nixlore.dev>
References: <392493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392493/commits/ceb02541b6a0de454df9a9e3e1a95d5cb5193069
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/ausweiskopie/package.nix | 76 ++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/au/ausweiskopie/package.nix

diff --git a/pkgs/by-name/au/ausweiskopie/package.nix b/pkgs/by-name/au/ausweiskopie/package.nix
new file mode 100644
index 000000000000..2a33cdd80b6f
--- /dev/null
+++ b/pkgs/by-name/au/ausweiskopie/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  enableModern ? true,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ausweiskopie";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Varbin";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-axy/cI5n2uvMKZ2Fkb0seFMRBKv6rpU01kgKSiQ10jE=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Meine Ausweiskopie";
+      exec = "ausweiskopie";
+      icon = "ausweiskopie";
+      desktopName = "Meine Ausweiskopie";
+      comment = "Create redacted copies of German identity cards";
+      categories = [
+        "Office"
+        "Viewer"
+      ];
+    })
+  ];
+
+  dependencies =
+    with python3Packages;
+    (
+      [
+        pillow
+        tkinter
+        importlib-resources
+      ]
+      ++ lib.optionals enableModern optional-dependencies.modern
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        dbus-next
+        pygobject3
+      ]
+    );
+
+  optional-dependencies.modern = [ python3Packages.ttkbootstrap ];
+
+  postInstall = ''
+    install -Dm644 ./src/ausweiskopie/resources/icon_colored.png $out/share/icons/hicolor/256x256/apps/ausweiskopie.png
+  '';
+
+  meta = {
+    description = "Create privacy friendly and legal copies of your Ausweisdokument";
+    homepage = "https://github.com/Varbin/ausweiskopie";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ e1mo ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ausweiskopie";
+  };
+}
