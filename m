From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Wed, 16 Oct 2024 14:43:26 +0000
Message-ID: <349055.patch.c66ce71793c2@nixpkgs.nixlore.dev>
In-Reply-To: <349055@nixpkgs.nixlore.dev>
References: <349055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349055/commits/c66ce71793c2578a8d3b95e5c42d001d54439c93
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmlinux-to-elf/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/vm/vmlinux-to-elf/package.nix

diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
new file mode 100644
index 000000000000..07db92995917
--- /dev/null
+++ b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3,
+  unstableGitUpdater,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "vmlinux-to-elf";
+  version = "0-unstable-2024-07-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marin-m";
+    repo = "vmlinux-to-elf";
+    rev = "da14e789596d493f305688e221e9e34ebf63cbb8";
+    hash = "sha256-GVoUIeJeLWCEFzrwiLX2h627ygQ7lX1qMp3hHT5O8O0=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = [
+    python3.pkgs.lz4
+    python3.pkgs.python-lzo
+    python3.pkgs.zstandard
+  ];
+
+  pythonImportsCheck = [ "vmlinux_to_elf" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Tool to recover a fully analyzable .ELF from a raw kernel, through extracting the kernel symbol table";
+    homepage = "https://github.com/marin-m/vmlinux-to-elf";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ KSJ2000 ];
+    mainProgram = "vmlinux-to-elf";
+  };
+}
