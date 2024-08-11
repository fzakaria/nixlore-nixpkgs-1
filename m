From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: 1.4.0 -> 1.5.0
Date: Sun, 11 Aug 2024 10:03:44 +0000
Message-ID: <333888.patch.8fe398eec8e3@nixpkgs.nixlore.dev>
In-Reply-To: <333888@nixpkgs.nixlore.dev>
References: <333888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333888/commits/8fe398eec8e328a58219a8904daf8a66b9a9ed8b
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/package.nix        | 43 +++++++++++++++++++
 .../package-management/nix-update/default.nix | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-update/package.nix
 delete mode 100644 pkgs/tools/package-management/nix-update/default.nix

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
new file mode 100644
index 000000000000..db47d4b5abd6
--- /dev/null
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, python3
+, fetchFromGitHub
+, nix
+, nix-prefetch-git
+, nixpkgs-fmt
+, nixpkgs-review
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nix-update";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = pname;
+    rev = version;
+    hash = "sha256-zWkJs6anDddTiUestnqGVfG1GErLJr5EarWI3DcKZpU=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+  ];
+
+  makeWrapperArgs = [
+    "--prefix" "PATH" ":" (lib.makeBinPath [ nix nix-prefetch-git nixpkgs-fmt nixpkgs-review ])
+  ];
+
+  checkPhase = ''
+    $out/bin/nix-update --help >/dev/null
+  '';
+
+  meta = with lib; {
+    description = "Swiss-knife for updating nix packages";
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/Mic92/nix-update/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda mic92 zowoq ];
+    mainProgram = "nix-update";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/package-management/nix-update/default.nix b/pkgs/tools/package-management/nix-update/default.nix
deleted file mode 100644
index 991ee6eb4271..000000000000
--- a/pkgs/tools/package-management/nix-update/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-, nix
-, nix-prefetch-git
-, nixpkgs-fmt
-, nixpkgs-review
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "nix-update";
-  version = "1.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Mic92";
-    repo = pname;
-    rev = version;
-    hash = "sha256-gldeiq/R7EIvMZ3tkedSSumBour47LFrwDEiNS9tSSA=";
-  };
-
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-  ];
-
-  makeWrapperArgs = [
-    "--prefix" "PATH" ":" (lib.makeBinPath [ nix nix-prefetch-git nixpkgs-fmt nixpkgs-review ])
-  ];
-
-  checkPhase = ''
-    $out/bin/nix-update --help >/dev/null
-  '';
-
-  meta = with lib; {
-    description = "Swiss-knife for updating nix packages";
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/Mic92/nix-update/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda mic92 zowoq ];
-    mainProgram = "nix-update";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0420320704d3..0e497733c427 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38776,8 +38776,6 @@ with pkgs;
 
   nix-query-tree-viewer = callPackage ../tools/nix/nix-query-tree-viewer { };
 
-  nix-update = callPackage ../tools/package-management/nix-update { };
-
   nix-update-source = callPackage ../tools/package-management/nix-update-source { };
 
   nix-script = callPackage ../tools/nix/nix-script { };
