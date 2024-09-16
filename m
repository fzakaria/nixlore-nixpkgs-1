From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nix-update: get rid of rec
Date: Mon, 16 Sep 2024 21:03:49 +0000
Message-ID: <342397.patch.f19ef0899874@nixpkgs.nixlore.dev>
In-Reply-To: <342397@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397/commits/f19ef08998749070aa94a1819f11adfdabf7025e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that nix-update-script can refer to nix-update itself.
---
 pkgs/by-name/ni/nix-update/package.nix | 97 +++++++++++++-------------
 1 file changed, 50 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 7b2a16216da9..884862c4f3aa 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -8,52 +8,55 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "nix-update";
-  version = "1.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Mic92";
-    repo = "nix-update";
-    rev = "refs/tags/${version}";
-    hash = "sha256-JXls4EgMDAWtd736nXS2lYTUv9QIjRpkCTimxNtMN7Q=";
-  };
-
-  nativeBuildInputs = [ python3Packages.setuptools ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [
-      nix
-      nix-prefetch-git
-      nixpkgs-review
-    ])
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    $out/bin/nix-update --help >/dev/null
-
-    runHook postCheck
-  '';
-
-  passthru = {
-    nix-update-script = callPackage ./nix-update-script.nix { };
-  };
-
-  meta = {
-    homepage = "https://github.com/Mic92/nix-update/";
-    description = "Swiss-knife for updating nix packages";
-    changelog = "https://github.com/Mic92/nix-update/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      figsoda
-      mic92
+let
+  self = python3Packages.buildPythonApplication {
+    pname = "nix-update";
+    version = "1.5.1";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "Mic92";
+      repo = "nix-update";
+      rev = "refs/tags/${self.version}";
+      hash = "sha256-JXls4EgMDAWtd736nXS2lYTUv9QIjRpkCTimxNtMN7Q=";
+    };
+
+    nativeBuildInputs = [ python3Packages.setuptools ];
+
+    makeWrapperArgs = [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [
+        nix
+        nix-prefetch-git
+        nixpkgs-review
+      ])
     ];
-    mainProgram = "nix-update";
+
+    checkPhase = ''
+      runHook preCheck
+
+      $out/bin/nix-update --help >/dev/null
+
+      runHook postCheck
+    '';
+
+    passthru = {
+      nix-update-script = callPackage ./nix-update-script.nix { nix-update = self; };
+    };
+
+    meta = {
+      homepage = "https://github.com/Mic92/nix-update/";
+      description = "Swiss-knife for updating nix packages";
+      changelog = "https://github.com/Mic92/nix-update/releases/tag/${self.version}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        figsoda
+        mic92
+      ];
+      mainProgram = "nix-update";
+    };
   };
-}
+in
+self
