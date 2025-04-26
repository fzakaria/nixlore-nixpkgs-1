From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trash-d: init at 20
Date: Sat, 26 Apr 2025 17:17:25 +0000
Message-ID: <402078.patch.e21bfdc66f1e@nixpkgs.nixlore.dev>
In-Reply-To: <402078@nixpkgs.nixlore.dev>
References: <402078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402078/commits/e21bfdc66f1e69c475f1012f6ac36db6ddb2f3cb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trash-d/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/tr/trash-d/package.nix

diff --git a/pkgs/by-name/tr/trash-d/package.nix b/pkgs/by-name/tr/trash-d/package.nix
new file mode 100644
index 000000000000..bd8211941d9f
--- /dev/null
+++ b/pkgs/by-name/tr/trash-d/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dub,
+  installShellFiles,
+  just,
+  ldc,
+  scdoc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "trash-d";
+  version = "20";
+
+  src = fetchFromGitHub {
+    owner = "rushsteve1";
+    repo = "trash-d";
+    tag = version;
+    hash = "sha256-x76kEqgwJGW4wmEyr3XzEXZ2AvRsm9ewrfjRjIsOphw=";
+  };
+
+  preConfigure = ''
+    # dub needs a writable home
+    export DUB_HOME=$(mktemp -d)
+
+    # don't compile as static binary
+    substituteInPlace dub.json \
+      --replace-fail '["-static"]' '[]'
+
+    # configure the default task for `just`
+    substituteInPlace Justfile \
+      --replace-fail '@just --list' '@just all'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    dub
+    installShellFiles
+    just
+    ldc
+    scdoc
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/trash -t "$out/bin"
+    installManPage build/trash.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Near drop-in replacement for rm that uses the trash bin";
+    homepage = "https://github.com/rushsteve1/trash-d/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    mainProgram = "trash";
+    platforms = lib.platforms.unix;
+  };
+}
