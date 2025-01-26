From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isd: init at 0.2.0
Date: Sun, 26 Jan 2025 10:17:10 +0000
Message-ID: <376933.patch.b3a9a3e0fc3e@nixpkgs.nixlore.dev>
In-Reply-To: <376933@nixpkgs.nixlore.dev>
References: <376933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376933/commits/b3a9a3e0fc3e71193341580aa2732b83317e8c87
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isd/package.nix | 60 +++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/is/isd/package.nix

diff --git a/pkgs/by-name/is/isd/package.nix b/pkgs/by-name/is/isd/package.nix
new file mode 100644
index 000000000000..7367dcfdb279
--- /dev/null
+++ b/pkgs/by-name/is/isd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "isd";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "isd-project";
+    repo = "isd";
+    tag = "v${version}";
+    hash = "sha256-YOQoI9PB096C/wNF9y5nrXkpJGbO6cXQ2U6I2Ece2PM=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    pfzy
+    pydantic
+    pydantic-settings
+    textual
+    types-pyyaml
+    xdg-base-dirs
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic"
+    "pydantic-settings"
+    "types-pyyaml"
+  ];
+
+  pythonImportsCheck = [
+    "isd"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI to interactively work with systemd units";
+    longDescription = ''
+      isd (interactive systemd) is a TUI offering fuzzy search for systemd
+      units, auto-refreshing previews, smart `sudo` handling, and a fully
+      customizable interface for power-users and newcomers alike.
+    '';
+    homepage = "https://github.com/isd-project/isd";
+    changelog = "https://github.com/isd-project/isd/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      eljamm
+    ];
+    mainProgram = "isd";
+  };
+}
