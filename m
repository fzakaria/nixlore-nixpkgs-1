From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: init at 1.12.3
Date: Thu, 23 May 2024 10:17:01 +0000
Message-ID: <313949.patch.f26cd7e030bd@nixpkgs.nixlore.dev>
In-Reply-To: <313949@nixpkgs.nixlore.dev>
References: <313949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313949/commits/f26cd7e030bde97d3ad6cded3fecd1ba551654ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basedpyright/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ba/basedpyright/package.nix

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
new file mode 100644
index 000000000000..6ca729c20f06
--- /dev/null
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "basedpyright";
+  version = "1.12.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DetachHead";
+    repo = "basedpyright";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-n4jiKxkXGCKJkuXSsUktsiJQuCcZ+D/RJH/ippnOVw8=";
+  };
+
+  npmDepsHash = "sha256-4yc53xonguaPIem5/iWDw1g9D4DwuIBOTTny0UmhPB0=";
+
+  # makeCacheWritable = true;
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  meta = {
+    description = "Pyright fork with various type checking improvements, improved vscode support and pylance features built into the language server";
+    homepage = "https://github.com/DetachHead/basedpyright";
+    changelog = "https://github.com/DetachHead/basedpyright/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "basedpyright";
+  };
+}
