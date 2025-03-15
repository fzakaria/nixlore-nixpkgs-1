From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-qjs: init at 0-unstable-2025-03-14
Date: Sat, 15 Mar 2025 10:31:45 +0000
Message-ID: <390095.patch.6ed8345b27dc@nixpkgs.nixlore.dev>
In-Reply-To: <390095@nixpkgs.nixlore.dev>
References: <390095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390095/commits/6ed8345b27dc8efa89195ad2ceabcae1ed8b2cff
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-qjs/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/librime-qjs/package.nix

diff --git a/pkgs/by-name/li/librime-qjs/package.nix b/pkgs/by-name/li/librime-qjs/package.nix
new file mode 100644
index 000000000000..1a82ff90012b
--- /dev/null
+++ b/pkgs/by-name/li/librime-qjs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  quickjs-ng,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "librime-qjs";
+  version = "0-unstable-2025-03-14";
+
+  src = fetchFromGitHub {
+    owner = "HuangJian";
+    repo = "librime-qjs";
+    rev = "aee33c3adb729543c4cb67b9ca29a5f0d8866cf1";
+    hash = "sha256-wgdWaDIpiU2XEoQLoyIs/8aeSGHYYhQILbq/GVdr1Z4=";
+  };
+
+  propagatedBuildInputs = [ quickjs-ng ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp --archive --verbose src/ tests/ $out
+    install --mode=644 --verbose --target-directory=$out CMakeLists.txt LICENSE readme.md
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Bring a fresh JavaScript plugin ecosystem to the Rime Input Method Engine";
+    homepage = "https://github.com/HuangJian/librime-qjs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ xyenon ];
+  };
+}
