From: "emanuel" <134736553+EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: init at 0-unstable-2025-02-21
Date: Fri, 28 Feb 2025 21:02:34 +0000
Message-ID: <385896.patch.9cce9ff7fdad@nixpkgs.nixlore.dev>
In-Reply-To: <385896@nixpkgs.nixlore.dev>
References: <385896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385896/commits/9cce9ff7fdad1908cb0c3220da7ebf1a64acf565
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/el/eliza/package.nix

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
new file mode 100644
index 000000000000..f760e5eadb77
--- /dev/null
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  clang,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eliza";
+  version = "0-unstable-2025-02-21";
+  src = fetchFromGitHub {
+    owner = "anthay";
+    repo = "ELIZA";
+    rev = "27bcf6e5fb1d32812cc0aab8133fa5e395d41773";
+    hash = "sha256-/i8mckRQWTK1yI/MNaieSuE+dx94DMdrABkqf/bXQbM=";
+  };
+
+  nativeBuildInputs = [
+    clang
+  ];
+
+  doCheck = true;
+
+  # Unit tests are executed automatically on execution
+  checkPhase = ''
+    runHook preCheck
+    ./eliza --help
+    runHook postCheck
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    clang++ -std=c++20 -pedantic -o eliza ./src/eliza.cpp
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -m555 ./eliza $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Simulation in C++ of Joseph Weizenbaum’s 1966 ELIZA";
+    longDescription = ''
+      This is an implementation in C++ of ELIZA that attempts to be as close
+      to the original as possible.
+      It was made to closely follow Joseph Weizenbaum’s description of his program
+      given in his January 1966 Communications of the ACM paper, and later changed
+      to follow the ELIZA source code found on 2021 and the SLIP programming
+      function HASH(D,N) found on 2022.
+      It is controlled by a script identical to the one given in the appendix of
+      the 1966 paper.
+    '';
+    license = lib.licenses.cc0;
+    mainProgram = "eliza";
+    homepage = "https://github.com/anthay/ELIZA";
+    maintainers = with lib.maintainers; [ EmanuelM153 ];
+    platforms = lib.platforms.all;
+  };
+})
