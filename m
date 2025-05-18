From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linyaps-box: init at 2.0.0-rc.4
Date: Sun, 18 May 2025 04:38:05 +0000
Message-ID: <408244.patch.68143e4d8bd7@nixpkgs.nixlore.dev>
In-Reply-To: <408244@nixpkgs.nixlore.dev>
References: <408244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408244/commits/68143e4d8bd771f5edb3a8db52483da33ac2eb08
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-box/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/li/linyaps-box/package.nix

diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
new file mode 100644
index 000000000000..21c8d00590ee
--- /dev/null
+++ b/pkgs/by-name/li/linyaps-box/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  autoPatchelfHook,
+  libcap,
+  nlohmann_json,
+  cli11,
+  gtest,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linyaps-box";
+  version = "2.0.0-rc.4";
+
+  src = fetchFromGitHub {
+    owner = "OpenAtom-Linyaps";
+    repo = "linyaps-box";
+    tag = finalAttrs.version;
+    hash = "sha256-Egy7/c6spwP5RkO6Qn8YRLmQSC+7xlFISm/bp94wkO0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    autoPatchelfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libcap
+    nlohmann_json
+    cli11
+    gtest
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple OCI runtime mainly used by linyaps";
+    homepage = "https://github.com/OpenAtom-Linyaps/linyaps-box";
+    mainProgram = "ll-box";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
