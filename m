From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-language-server: init at 0.3.5
Date: Thu, 13 Mar 2025 11:09:06 +0000
Message-ID: <389483.patch.d6934a0b4dbd@nixpkgs.nixlore.dev>
In-Reply-To: <389483@nixpkgs.nixlore.dev>
References: <389483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389483/commits/d6934a0b4dbde0427f536e265d852a05bad54423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/systemd-language-server/package.nix    | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sy/systemd-language-server/package.nix

diff --git a/pkgs/by-name/sy/systemd-language-server/package.nix b/pkgs/by-name/sy/systemd-language-server/package.nix
new file mode 100644
index 000000000000..d53e998b8e12
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-language-server/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pandoc,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "systemd-language-server";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "psacawa";
+    repo = "systemd-language-server";
+    tag = version;
+    hash = "sha256-QRd2mV4qRh4OfVJ2/5cOm3Wh8ydsLTG9Twp346DHjs0=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    lxml
+    pygls
+  ];
+
+  pythonImportsCheck = [ "systemd_language_server" ];
+
+  nativeCheckInputs = [
+    pandoc
+    python3Packages.pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Language Server for Systemd unit files";
+    homepage = "https://github.com/psacawa/systemd-language-server";
+    changelog = "https://github.com/psacawa/systemd-language-server/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "systemd-language-server";
+  };
+}
