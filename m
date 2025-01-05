From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbg: init at 0-unstable-2024-01-04
Date: Sun, 05 Jan 2025 11:59:04 +0000
Message-ID: <371106.patch.5b2b7cfb0228@nixpkgs.nixlore.dev>
In-Reply-To: <371106@nixpkgs.nixlore.dev>
References: <371106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371106/commits/5b2b7cfb02288c53a50c60b3fe7d7fdaae1efc17
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zb/zbg/package.nix | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/zb/zbg/package.nix

diff --git a/pkgs/by-name/zb/zbg/package.nix b/pkgs/by-name/zb/zbg/package.nix
new file mode 100644
index 000000000000..38b417f6af86
--- /dev/null
+++ b/pkgs/by-name/zb/zbg/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+  versionCheckHook,
+  unstableGitUpdater,
+}:
+ocamlPackages.buildDunePackage {
+  pname = "zbg";
+  version = "0-unstable-2024-01-04";
+
+  src = fetchFromGitHub {
+    owner = "chshersh";
+    repo = "zbg";
+    rev = "9fa381bd0301027e5ac25ef157b6c0075c00f6f2";
+    hash = "sha256-oWxUaxWSF46uMcPAnR6PWI8Xf4cQkoYyeRdWN7GOcE0=";
+  };
+
+  minimalOCamlVersion = "3.7";
+
+  buildInputs = with ocamlPackages; [
+    ansiterminal
+    core
+    core_unix
+    ppx_assert
+    ppx_deriving
+    ppx_inline_test
+    ppx_jane
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Zero Bullshit Git";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ NotAShelf ];
+    mainProgram = "zbg";
+  };
+}
