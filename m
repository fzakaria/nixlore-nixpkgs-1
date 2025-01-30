From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb-dashboard: init at 0.17.3
Date: Thu, 30 Jan 2025 15:58:46 +0000
Message-ID: <378042.patch.a10a0c0ab492@nixpkgs.nixlore.dev>
In-Reply-To: <378042@nixpkgs.nixlore.dev>
References: <378042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378042/commits/a10a0c0ab49203f51ede4b92efa5f4a69344ad66
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gd/gdb-dashboard/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdb-dashboard/package.nix

diff --git a/pkgs/by-name/gd/gdb-dashboard/package.nix b/pkgs/by-name/gd/gdb-dashboard/package.nix
new file mode 100644
index 000000000000..9a966398efcf
--- /dev/null
+++ b/pkgs/by-name/gd/gdb-dashboard/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gdb,
+  makeWrapper,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "gdb-dashboard";
+  version = "0.17.3";
+
+  src = fetchFromGitHub {
+    owner = "cyrus-and";
+    repo = "gdb-dashboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x3XcAJdj2Q8s+ZkIBHpGZvCroedPzBmqt5W9Hc1FL7s=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ python3Packages.pygments ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gdb-dashboard
+    cp -r .gdbinit $out/share/gdb-dashboard/gdbinit
+    makeWrapper ${gdb}/bin/gdb $out/bin/gdb-dashboard \
+      --add-flags "-q -x $out/share/gdb-dashboard/gdbinit"
+
+    p=$(toPythonPath ${python3Packages.pygments})
+    sed -i "/import os/a import os; import sys; sys.path[0:0] = '$p'.split(':')" \
+       $out/share/gdb-dashboard/gdbinit
+
+    runHook postInstall
+  '';
+
+  # there are no tests as this is a wrapper
+
+  meta = {
+    description = "Modular visual interface for GDB in Python";
+    homepage = "https://github.com/cyrus-and/gdb-dashboard";
+    downloadPage = "https://github.com/cyrus-and/gdb-dashboard";
+    changelog = "https://github.com/cyrus-and/gdb-dashboard/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
