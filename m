From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockstat: init at 1.1.0
Date: Mon, 20 Jan 2025 16:47:04 +0000
Message-ID: <375344.patch.be661baa7d89@nixpkgs.nixlore.dev>
In-Reply-To: <375344@nixpkgs.nixlore.dev>
References: <375344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375344/commits/be661baa7d89d7c0fd80dcdcd68aac2d9eca8c8f
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sockstat/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/so/sockstat/package.nix

diff --git a/pkgs/by-name/so/sockstat/package.nix b/pkgs/by-name/so/sockstat/package.nix
new file mode 100644
index 000000000000..639da48577bd
--- /dev/null
+++ b/pkgs/by-name/so/sockstat/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sockstat";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mezantrop";
+    repo = "sockstat";
+    tag = finalAttrs.version;
+    hash = "sha256-7VfideKNWlWb9nnAL2TK7HiD0T5EJsQiagT2kPMwrdA=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin sockstat
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "FreeBSD-like sockstat for macOS using libproc";
+    homepage = "https://github.com/mezantrop/sockstat";
+    changelog = "https://github.com/mezantrop/sockstat/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "sockstat";
+  };
+})
