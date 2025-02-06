From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-histdb: init at 0-unstable-2024-04-18
Date: Thu, 06 Feb 2025 16:27:19 +0000
Message-ID: <379862.patch.4dbad1c78157@nixpkgs.nixlore.dev>
In-Reply-To: <379862@nixpkgs.nixlore.dev>
References: <379862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379862/commits/4dbad1c78157a01e03a9ea8efcffcec692b216c9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: FliegendeWurst <arne.keller@posteo.de>
---
 pkgs/by-name/zs/zsh-histdb/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-histdb/package.nix

diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
new file mode 100644
index 000000000000..5ad1773e2323
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-histdb/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  zsh,
+  sqlite,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "zsh-histdb";
+  version = "0-unstable-2024-04-18";
+
+  src = fetchFromGitHub {
+    owner = "larkery";
+    repo = "zsh-histdb";
+    rev = "90a6c104d0fcc0410d665e148fa7da28c49684eb";
+    hash = "sha256-vtG1poaRVbfb/wKPChk1WpPgDq+7udLqLfYfLqap4Vg=";
+  };
+
+  postPatch = ''
+    substituteInPlace sqlite-history.zsh \
+      --replace-fail 'sqlite3' '"${lib.getExe sqlite}"'
+  '';
+
+  buildInputs = [
+    zsh
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/share/zsh-histdb/ \
+      sqlite-history.zsh histdb-interactive.zsh histdb-{merge,migrate}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "History database for Zsh, based on SQLite";
+    homepage = "https://github.com/larkery/zsh-histdb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fliegendewurst
+      luochen1990
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
