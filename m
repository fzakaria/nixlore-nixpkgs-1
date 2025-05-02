From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Fri, 02 May 2025 08:26:20 +0000
Message-ID: <403580.patch.cc15e8e46a43@nixpkgs.nixlore.dev>
In-Reply-To: <403580@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580/commits/cc15e8e46a43fd4c6b7342e4f4eecebfb93f988f
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fz/fzf-tab-completion/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fz/fzf-tab-completion/package.nix

diff --git a/pkgs/by-name/fz/fzf-tab-completion/package.nix b/pkgs/by-name/fz/fzf-tab-completion/package.nix
new file mode 100644
index 000000000000..882c1e4e2518
--- /dev/null
+++ b/pkgs/by-name/fz/fzf-tab-completion/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenvNoCC,
+  withReadlineSupport ? !stdenvNoCC.hostPlatform.isAarch,
+}:
+
+let
+  drvArgs = {
+    pname = "fzf-tab-completion";
+    version = "0-unstable-2026-01-31";
+
+    src = fetchFromGitHub {
+      owner = "lincheney";
+      repo = "fzf-tab-completion";
+      rev = "7014e0a7cd68fe3530e2f58c45740d17e98f05b8";
+      hash = "sha256-qxHvd91QOv4LATikWGaL4AqEM52volP8TCYXhpZKtsA=";
+    };
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    postInstall = ''
+      install -Dt $out/share/fzf-tab-completion \
+        bash/fzf-bash-completion.sh \
+        node/fzf-node-completion.js \
+        python/fzf_python_completion.py \
+        zsh/fzf-zsh-completion.sh
+    '';
+
+    passthru.updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+
+    meta = {
+      description = "Tab completion using fzf";
+      homepage = "https://github.com/lincheney/fzf-tab-completion";
+      license = lib.licenses.gpl3Only;
+      maintainers = [ lib.maintainers.bmrips ];
+      platforms = lib.platforms.all;
+    };
+  };
+in
+
+if !withReadlineSupport then
+  stdenvNoCC.mkDerivation drvArgs
+else
+  rustPlatform.buildRustPackage (
+    drvArgs
+    // {
+      sourceRoot = "source/readline/";
+      cargoHash = "sha256-Y9zQej5tW3DkptwnqdxxJTFgh1RL/r8xZultCoz0nYg=";
+      postInstall = ''
+        env -C .. install -Dt $out/bin/ readline/bin/rl_custom_complete
+        env -C .. ${drvArgs.postInstall}
+      '';
+    }
+  )
