From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vsce: move to by-name
Date: Fri, 16 Aug 2024 08:12:29 +0000
Message-ID: <335057.patch.02470a2f881e@nixpkgs.nixlore.dev>
In-Reply-To: <335057@nixpkgs.nixlore.dev>
References: <335057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335057/commits/02470a2f881e2885b3c84edc1f975d8d6fa68e01
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsce/package.nix        | 49 +++++++++++++++++++++++++
 pkgs/development/tools/vsce/default.nix | 49 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/vs/vsce/package.nix
 delete mode 100644 pkgs/development/tools/vsce/default.nix

diff --git a/pkgs/by-name/vs/vsce/package.nix b/pkgs/by-name/vs/vsce/package.nix
new file mode 100644
index 000000000000..3ad734efdce9
--- /dev/null
+++ b/pkgs/by-name/vs/vsce/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, buildNpmPackage
+, fetchFromGitHub
+, pkg-config
+, libsecret
+, darwin
+, python3
+, testers
+, vsce
+}:
+
+buildNpmPackage rec {
+  pname = "vsce";
+  version = "2.31.1";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "vscode-vsce";
+    rev = "v${version}";
+    hash = "sha256-VXZBuaJn0VGpq1sIwsp+OcYErYShTCcU/FnTgDHmf7g=";
+  };
+
+  npmDepsHash = "sha256-Ftf6m5gRcYnkYfRx9vUys9uax8pwyyjUbfw3am8WriA=";
+
+  postPatch = ''
+    substituteInPlace package.json --replace '"version": "0.0.0"' '"version": "${version}"'
+  '';
+
+  nativeBuildInputs = [ pkg-config python3 ];
+
+  buildInputs = [ libsecret ]
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit Security ]);
+
+  makeCacheWritable = true;
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = vsce;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/microsoft/vscode-vsce";
+    description = "Visual Studio Code Extension Manager";
+    maintainers = with maintainers; [ aaronjheng ];
+    license = licenses.mit;
+    mainProgram = "vsce";
+  };
+}
diff --git a/pkgs/development/tools/vsce/default.nix b/pkgs/development/tools/vsce/default.nix
deleted file mode 100644
index 3ad734efdce9..000000000000
--- a/pkgs/development/tools/vsce/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, buildNpmPackage
-, fetchFromGitHub
-, pkg-config
-, libsecret
-, darwin
-, python3
-, testers
-, vsce
-}:
-
-buildNpmPackage rec {
-  pname = "vsce";
-  version = "2.31.1";
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "vscode-vsce";
-    rev = "v${version}";
-    hash = "sha256-VXZBuaJn0VGpq1sIwsp+OcYErYShTCcU/FnTgDHmf7g=";
-  };
-
-  npmDepsHash = "sha256-Ftf6m5gRcYnkYfRx9vUys9uax8pwyyjUbfw3am8WriA=";
-
-  postPatch = ''
-    substituteInPlace package.json --replace '"version": "0.0.0"' '"version": "${version}"'
-  '';
-
-  nativeBuildInputs = [ pkg-config python3 ];
-
-  buildInputs = [ libsecret ]
-    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit Security ]);
-
-  makeCacheWritable = true;
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = vsce;
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/microsoft/vscode-vsce";
-    description = "Visual Studio Code Extension Manager";
-    maintainers = with maintainers; [ aaronjheng ];
-    license = licenses.mit;
-    mainProgram = "vsce";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d43609da0e2b..0052d43bdd0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34425,8 +34425,6 @@ with pkgs;
 
   vpv = callPackage ../applications/graphics/vpv { };
 
-  vsce = callPackage ../development/tools/vsce { };
-
   vscode = callPackage ../applications/editors/vscode/vscode.nix { };
   vscode-fhs = vscode.fhs;
   vscode-fhsWithPackages = vscode.fhsWithPackages;
