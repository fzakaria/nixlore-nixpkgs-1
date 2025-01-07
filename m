From: "Roman Maksimovich" <r.a.maksimovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pshash: init at 0.1.14.6
Date: Tue, 07 Jan 2025 16:51:05 +0000
Message-ID: <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
In-Reply-To: <371852@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852/commits/68937e3e06ec6509f66193c3b680637f0c3611bf
X-GitHub-Login: thornoar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ps/pshash/package.nix

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
new file mode 100644
index 000000000000..fcc3f5b74e99
--- /dev/null
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -0,0 +1,41 @@
+{
+  haskellPackages,
+  fetchFromGitHub,
+  lib,
+}:
+haskellPackages.mkDerivation rec {
+  pname = "pshash";
+  version = "0.1.14.6";
+  src = fetchFromGitHub {
+    owner = "thornoar";
+    repo = "pshash";
+    tag = "v${version}";
+    hash = "sha256-gqIdfIC8f9aF4ojHBhKOTvIr34kuTGQ5R/q1D+0c4bA=";
+  };
+
+  postPatch = ''
+    patchShebangs --build test/output.sh
+  '';
+
+  isLibrary = false;
+  isExecutable = true;
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    test/output.sh dist/build/pshash/pshash
+    runHook postCheck
+  '';
+
+  executableHaskellDepends = with haskellPackages; [
+    base
+    containers
+    directory
+  ];
+
+  license = lib.licenses.mit;
+  description = "Functional pseudo-hash password creation tool";
+  homepage = "https://github.com/thornoar/pshash";
+  maintainers = with lib.maintainers; [ thornoar ];
+  mainProgram = "pshash";
+}
