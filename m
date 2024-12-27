From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtnbdbackup: init at 2.18
Date: Fri, 27 Dec 2024 09:55:29 +0000
Message-ID: <368514.patch.3fcaaee36bf6@nixpkgs.nixlore.dev>
In-Reply-To: <368514@nixpkgs.nixlore.dev>
References: <368514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368514/commits/3fcaaee36bf6487f10deee312e314ccbd9155e1c
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnbdackup: format correctly
---
 pkgs/by-name/vi/virtnbdbackup/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/vi/virtnbdbackup/package.nix

diff --git a/pkgs/by-name/vi/virtnbdbackup/package.nix b/pkgs/by-name/vi/virtnbdbackup/package.nix
new file mode 100644
index 000000000000..2cae4225b483
--- /dev/null
+++ b/pkgs/by-name/vi/virtnbdbackup/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "virtnbdbackup";
+  version = "2.18";
+
+  src = fetchFromGitHub {
+    owner = "abbbi";
+    repo = "virtnbdbackup";
+    tag = "v${version}";
+    hash = "sha256-0ZM3Xu3CbAuN60d0L32odNu9DfnOEDx3X03mFpDFZ6Y=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    libvirt
+    tqdm
+    libnbd
+    lz4
+    lxml
+    paramiko
+    typing-extensions
+    colorlog
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "-V" ];
+
+  meta = {
+    description = "Backup utility for Libvirt/qemu/kvm";
+    homepage = "https://github.com/abbbi/virtnbdbackup";
+    changelog = "https://github.com/abbbi/virtnbdbackup/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "virtnbdbackup";
+  };
+}
