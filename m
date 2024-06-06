From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elia: init at 1.9.0
Date: Thu, 06 Jun 2024 16:08:30 +0000
Message-ID: <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
In-Reply-To: <317782@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782/commits/471d09298ebf9c7325768b324df388525d701392
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elia/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/el/elia/package.nix

diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
new file mode 100644
index 000000000000..600620ff9b82
--- /dev/null
+++ b/pkgs/by-name/el/elia/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "elia";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "elia";
+    rev = "refs/tags/${version}";
+    hash = "sha256-tf5FU1k140g84/BxruFXQS2h3kL1hSCvDv9kljPI410=";
+  };
+
+  pythonRelaxDeps = [
+    "textual"
+  ];
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    aiosqlite
+    click
+    click-default-group
+    google-generativeai
+    greenlet
+    humanize
+    litellm
+    pyperclip
+    sqlmodel
+    xdg-base-dirs
+    textual
+  ];
+
+  pythonImportsCheck = [ "elia_chat" ];
+
+  meta = with lib; {
+    description = "Snappy, keyboard-centric terminal user interface for interacting with large language models";
+    homepage = "https://github.com/darrenburns/elia";
+    changelog = "https://github.com/darrenburns/elia/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "elia";
+  };
+}
