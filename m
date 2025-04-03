From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nix-update: simplify expression
Date: Thu, 03 Apr 2025 21:42:34 +0000
Message-ID: <395864.patch.991ddfebd853@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864/commits/991ddfebd8539981f77c2567ac99b394935a2f4a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/package.nix | 98 +++++++++++++-------------
 1 file changed, 48 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index fd0194e180f6..ce343a85db56 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -6,57 +6,55 @@
   nix-prefetch-git,
   nixpkgs-review,
   python3Packages,
+  nix-update,
 }:
 
-let
-  self = python3Packages.buildPythonApplication {
-    pname = "nix-update";
-    version = "1.11.0";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "Mic92";
-      repo = "nix-update";
-      tag = self.version;
-      hash = "sha256-G5YehePEMhTgxCnLp8Dg+bDHvOe+QltlCkQHVwMtYx0=";
-    };
-
-    build-system = [ python3Packages.setuptools ];
-
-    makeWrapperArgs = [
-      "--prefix"
-      "PATH"
-      ":"
-      (lib.makeBinPath [
-        nix
-        nix-prefetch-git
-        nixpkgs-review
-      ])
-    ];
+python3Packages.buildPythonApplication rec {
+  pname = "nix-update";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "nix-update";
+    tag = version;
+    hash = "sha256-G5YehePEMhTgxCnLp8Dg+bDHvOe+QltlCkQHVwMtYx0=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      nix
+      nix-prefetch-git
+      nixpkgs-review
+    ])
+  ];
+
+  checkPhase = ''
+    runHook preCheck
 
-    checkPhase = ''
-      runHook preCheck
-
-      $out/bin/nix-update --help >/dev/null
-
-      runHook postCheck
-    '';
-
-    passthru = {
-      nix-update-script = callPackage ./nix-update-script.nix { nix-update = self; };
-    };
-
-    meta = {
-      description = "Swiss-knife for updating nix packages";
-      homepage = "https://github.com/Mic92/nix-update/";
-      changelog = "https://github.com/Mic92/nix-update/releases/tag/${self.version}";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        figsoda
-        mic92
-      ];
-      mainProgram = "nix-update";
-    };
+    $out/bin/nix-update --help >/dev/null
+
+    runHook postCheck
+  '';
+
+  passthru = {
+    nix-update-script = callPackage ./nix-update-script.nix { inherit nix-update; };
+  };
+
+  meta = {
+    description = "Swiss-knife for updating nix packages";
+    homepage = "https://github.com/Mic92/nix-update/";
+    changelog = "https://github.com/Mic92/nix-update/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      figsoda
+      mic92
+    ];
+    mainProgram = "nix-update";
   };
-in
-self
+}
