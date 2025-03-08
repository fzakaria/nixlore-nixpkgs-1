From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codipack: init at 2.3.1
Date: Sat, 08 Mar 2025 13:16:45 +0000
Message-ID: <388206.patch.f095c411d7be@nixpkgs.nixlore.dev>
In-Reply-To: <388206@nixpkgs.nixlore.dev>
References: <388206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388206/commits/f095c411d7be9df34e0b4580a68bccf9ae81090c
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codipack/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/co/codipack/package.nix

diff --git a/pkgs/by-name/co/codipack/package.nix b/pkgs/by-name/co/codipack/package.nix
new file mode 100644
index 000000000000..73fffb6c9935
--- /dev/null
+++ b/pkgs/by-name/co/codipack/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "codipack";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "SciCompKL";
+    repo = "CoDiPack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZD9P4yWcF9zGeTyw6ENAcGoPyc8QcBdNZNnqRV4MH8s=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast gradient evaluation in C++ based on Expression Templates";
+    homepage = "https://scicomp.rptu.de/software/codi/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      athas
+    ];
+  };
+})
