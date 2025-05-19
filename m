From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] katrain: init at 1.17
Date: Mon, 19 May 2025 04:16:19 +0000
Message-ID: <408590.patch.7c16f41f1005@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/7c16f41f1005f5a157eb81394e75d429c7137ed3
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katrain/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ka/katrain/package.nix

diff --git a/pkgs/by-name/ka/katrain/package.nix b/pkgs/by-name/ka/katrain/package.nix
new file mode 100644
index 000000000000..e797138abc09
--- /dev/null
+++ b/pkgs/by-name/ka/katrain/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  stdenv,
+}:
+let
+  kivymd_0_104_1 = python3.pkgs.kivymd.overridePythonAttrs (old: {
+    src = (
+      old.src.override {
+        rev = "0.104.1";
+        hash = "sha256-qWiZ5bKw4gQtTvhe4w0Cadk17TbFFQWC0hvSFz9K4xA=";
+      }
+    );
+  });
+in
+with python3.pkgs;
+buildPythonApplication rec {
+  pname = "katrain";
+  version = "v1.17.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sanderland";
+    repo = "katrain";
+    tag = version;
+    hash = "sha256-rc8tU0DnHEp2WmFROkETIMU9/iGDAL5W9fLxRa1jJDM=";
+  };
+
+  POETRY_DYNAMIC_VERSIONING_BYPASS = version;
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    chardet
+    docutils
+    ffpyplayer
+    kivy
+    kivymd_0_104_1
+    urllib3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ pygame ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ screeninfo ];
+
+  meta = with lib; {
+    homepage = "https://github.com/sanderland/katrain";
+    description = "Improve your Baduk skills by training with KataGo!";
+    longDescription = ''
+      Katrain is a Baduk (Go) GUI built around the KataGo GTP engine.
+
+      To fully utilize it, you should have:
+      - `xclip`: For clipboard integration with SGF files.
+      - `katago`: The actual AI engine that powers the analysis.
+
+      Both can be installed separately as:
+      pkgs.xclip (or pkgs.wl-clipboard-x11 for Wayland)
+      pkgs.katago
+
+      You'll need to point the katrain config file at katago yourself.
+
+      Alternatively, you can use the nixos module:
+      programs.katrain = {
+        enable = true;
+        withXClip = true; # or withWlClipboard for wayland
+      }
+    '';
+    mainProgram = "katrain";
+    license = "https://github.com/sanderland/katrain/blob/master/LICENSE";
+    maintainers = with maintainers; [ iofq ];
+  };
+}
