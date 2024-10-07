From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] steamctl: init at 0.9.5
Date: Mon, 07 Oct 2024 22:38:03 +0000
Message-ID: <347186.patch.7f1ff0aa68ae@nixpkgs.nixlore.dev>
In-Reply-To: <347186@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186/commits/7f1ff0aa68aef0e7aea1be8dd281061d66fbcac0
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamctl/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/st/steamctl/package.nix

diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
new file mode 100644
index 000000000000..e177a04103b6
--- /dev/null
+++ b/pkgs/by-name/st/steamctl/package.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "steamctl";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steamctl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-reNch5MP31MxyaeKUlANfizOXZXjtIDeSM1kptsWqkc=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies =
+    with python3.pkgs;
+    [
+      appdirs
+      argcomplete
+      arrow
+      beautifulsoup4
+      pyqrcode
+      steam
+      tqdm
+      vpk
+    ]
+    ++ steam.optional-dependencies.client;
+
+  pythonImportsCheck = [ "steamctl" ];
+
+  meta = {
+    description = "Take control of Steam from your terminal";
+    longDescription = ''
+      steamctl is an open-source CLI utility similar to steamcmd.
+
+      It provides access to a number of Steam features and data from the command line.
+
+      While it is possible to download apps and content from Steam, steamctl is not a game launcher.
+    '';
+    homepage = "https://github.com/ValvePython/steamctl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jackwilsdon ];
+    mainProgram = "steamctl";
+  };
+}
