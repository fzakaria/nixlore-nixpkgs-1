From: "bornedj" <borne.danielj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] angular-language-server: init at 18.2.0
Date: Fri, 20 Sep 2024 18:27:39 +0000
Message-ID: <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
In-Reply-To: <343326@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326/commits/c8f25c60d8f5c4234f724c409bdea77ad6b419cb
X-GitHub-Login: bornedj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/angular-language-server/package.nix    | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/an/angular-language-server/package.nix

diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
new file mode 100644
index 000000000000..42c4e4f1200b
--- /dev/null
+++ b/pkgs/by-name/an/angular-language-server/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  nodejs,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "angular-language-server";
+  version = "18.2.0";
+
+  src = fetchFromGitHub {
+    owner = "angular";
+    repo = "vscode-ng-language-service";
+    rev = "v${version}";
+    hash = "sha256-9+WWKvy/Vu4k0BzJwPEme+9+eDPI1QP0+Ds1CbErCN8=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-N0N0XbNQRN7SHkilzo/xNlmn9U/T/WL5x8ttTqUmXl0=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  buildInputs = [
+    nodejs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    tsc -b && yarn bazel build :npm
+
+    runHook postBuild
+  '';
+
+  meta = {
+    description = "Lsp for angular completions, AOT diagnostic, quick info and go to definitions";
+    homepage = "https://github.com/angular/vscode-ng-language-service";
+    changelog = "https://github.com/angular/vscode-ng-language-service/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "ngserver";
+    maintainers = with lib.maintainers; [ bornedj ];
+  };
+}
