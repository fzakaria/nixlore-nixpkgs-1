From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geminicommit: init at 0.2.7
Date: Fri, 16 May 2025 08:37:22 +0000
Message-ID: <407555.patch.2c3613456b53@nixpkgs.nixlore.dev>
In-Reply-To: <407555@nixpkgs.nixlore.dev>
References: <407555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407555/commits/2c3613456b534658810b90d8f329e97ab19600b1
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/tfkhdyt/geminicommit
---
 pkgs/by-name/ge/geminicommit/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ge/geminicommit/package.nix

diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
new file mode 100644
index 000000000000..c22a5d0fc0b4
--- /dev/null
+++ b/pkgs/by-name/ge/geminicommit/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "geminicommit";
+  version = "0.2.7";
+
+  src = fetchFromGitHub {
+    owner = "tfkhdyt";
+    repo = "geminicommit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dWJzS9vfEEvfPA5IS5WZDwoNMaXXNuVIb3p2xZvSbbQ=";
+  };
+
+  vendorHash = "sha256-+eKJLXgKuUHelUjD8MpMa+cRP+clmYK+1olcb/jmabk=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall =
+    let
+      cmd = finalAttrs.meta.mainProgram;
+    in
+    lib.optionalString (with stdenv; buildPlatform.canExecute hostPlatform) ''
+      # `geminicommit` requires write permissions to $HOME for its `config.toml`
+      # ... which is automatically initiated on startup
+      export HOME=$(mktemp -d)
+
+      for shell in bash zsh fish; do
+        installShellCompletion \
+          --cmd "${cmd}" \
+          --"$shell" <($out/bin/"${cmd}" completion "$shell")
+      done
+    '';
+
+  meta = {
+    description = "CLI that generates git commit messages with Google Gemini AI";
+    homepage = "https://github.com/tfkhdyt/geminicommit";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bryango ];
+    mainProgram = "geminicommit";
+  };
+})
