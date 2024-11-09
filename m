From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] xonsh.xontribs.xonsh-direnv: init at 1.6.5
Date: Sat, 09 Nov 2024 09:56:53 +0000
Message-ID: <354733.patch.92a755c01089@nixpkgs.nixlore.dev>
In-Reply-To: <354733@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733/commits/92a755c010899f094f3140cae1bc5e3a5d0d17d8
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/xontribs/default.nix    |  1 +
 .../xonsh/xontribs/xonsh-direnv/default.nix   | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix

diff --git a/pkgs/by-name/xo/xonsh/xontribs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/default.nix
index 162a5bdf52f4..db2719a2b8b8 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/default.nix
@@ -2,4 +2,5 @@
   callPackage,
 }:
 {
+  xonsh-direnv = callPackage ./xonsh-direnv { };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
new file mode 100644
index 000000000000..e4122feb09fe
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  direnv,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "xonsh-direnv";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "74th";
+    repo = "xonsh-direnv";
+    tag = version;
+    hash = "sha256-huBJ7WknVCk+WgZaXHlL+Y1sqsn6TYqMP29/fsUPSyU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    direnv
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Direnv support for Xonsh";
+    homepage = "https://github.com/74th/xonsh-direnv/";
+    changelog = "https://github.com/74th/xonsh-direnv/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ greg ];
+  };
+}
