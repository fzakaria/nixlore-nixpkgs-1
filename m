From: "pagedMov" <pagedMov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cy: init at 1.0.0
Date: Mon, 14 Oct 2024 22:35:40 +0000
Message-ID: <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
In-Reply-To: <348639@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639/commits/b7a9da6a9131c69bce66bd95defe970802269a3c
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cy/package.nix | 50 ++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/cy/cy/package.nix

diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
new file mode 100644
index 000000000000..80e74f926fac
--- /dev/null
+++ b/pkgs/by-name/cy/cy/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+buildGoModule {
+  pname = "cy";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cfoust";
+    repo = "cy";
+    rev = "refs/tags/v1.0.0";
+    hash = "sha256-W7xCAeoBn6nrSzkBX59qulIcgigeHhaaa38vfEEuaAQ=";
+  };
+
+  vendorHash = null;
+
+  buildPhase = ''
+    runHook preBuild
+    export GOCACHE=$PWD/.cache/go-build
+    go install ./cmd/cy/
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t $out/bin $GOPATH/bin/cy
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/cfoust/cy";
+    description = "Time traveling terminal multiplexer";
+    longDescription = ''
+      cy is an experimental terminal multiplexer that aims to be a simple, modern, and ergonomic alternative to tmux. Major features:
+      * Replay and search through any terminal session
+      * Shell command history that lets you insert (and revisit) any command you've ever run
+      * Flexible configuration with Janet, a simple imperative programming language
+      * Built-in fuzzy finding using concepts from fzf
+    '';
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "cy";
+    maintainers = with lib.maintainers; [ pagedmov ];
+  };
+}
