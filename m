From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cusf-predictor-wrapper: init at 0.0.1
Date: Sat, 19 Apr 2025 14:29:08 +0000
Message-ID: <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
In-Reply-To: <400088@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088/commits/3cdb4eceaaa8f0833e0ea504a2e2f393ae6b7274
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cu/cusf-predictor-wrapper/package.nix     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/cu/cusf-predictor-wrapper/package.nix

diff --git a/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
new file mode 100644
index 000000000000..8f0a9f4584d1
--- /dev/null
+++ b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  glib,
+  installShellFiles,
+}:
+stdenv.mkDerivation {
+  pname = "cusf_predictor_wrapper";
+  version = "0-unstable-2025-03-04";
+
+  src = fetchFromGitHub {
+    owner = "darksidelemm";
+    repo = "cusf_predictor_wrapper";
+    rev = "f4352834a037e3e2bf01a3fd7d5a25aa482e27c6";
+    hash = "sha256-C8/5x8tim6s0hWgCC7LpN1hesdVME5kpQFqDTEyXHtg=";
+  };
+
+  sourceRoot = "source/src";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    glib
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mv pred cusf_predictor_wrapper
+    installBin cusf_predictor_wrapper
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CUSF standalone predictor";
+    homepage = "https://github.com/darksidelemm/cusf_predictor_wrapper";
+    license = lib.licenses.gpl3;
+    mainProgram = "cusf_predictor_wrapper";
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
