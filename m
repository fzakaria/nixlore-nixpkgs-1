From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elia: init at 1.10.0
Date: Wed, 20 Nov 2024 15:45:44 +0000
Message-ID: <357585.patch.090219b410de@nixpkgs.nixlore.dev>
In-Reply-To: <357585@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585/commits/090219b410de903d44a7f074a4b2c1939b0b4a69
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elia/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/el/elia/package.nix

diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
new file mode 100644
index 000000000000..667b8930b8b8
--- /dev/null
+++ b/pkgs/by-name/el/elia/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+let
+  textual = python3Packages.textual.overrideAttrs rec {
+    version = "0.79.1";
+    src = fetchFromGitHub {
+      owner = "Textualize";
+      repo = "textual";
+      rev = "v${version}";
+      hash = "sha256-laGhjlsFWcSgDnTjLSJMdfM6BRZTezIzFSsyVUhpr3Q=";
+    };
+  };
+in
+python3Packages.buildPythonApplication rec {
+  pname = "elia";
+  version = "1.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "elia";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2CKArTo/frYLTI8qFWpkMZzpDoLDPttmMy6ZQpBDXkY=";
+  };
+
+  pythonRelaxDeps = [
+    "textual"
+  ];
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies =
+    [ textual ]
+    ++ (with python3Packages; [
+      aiosqlite
+      click
+      click-default-group
+      google-generativeai
+      greenlet
+      pydantic
+      humanize
+      litellm
+      pyperclip
+      sqlmodel
+      xdg-base-dirs
+    ]);
+
+  pythonImportsCheck = [ "elia_chat" ];
+
+  meta = {
+    description = "Snappy, keyboard-centric terminal user interface for interacting with large language models";
+    homepage = "https://github.com/darrenburns/elia";
+    changelog = "https://github.com/darrenburns/elia/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daru-san ];
+    mainProgram = "elia";
+  };
+}
