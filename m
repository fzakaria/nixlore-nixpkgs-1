From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maskprocessor: init at 0.73
Date: Mon, 06 Jan 2025 05:28:41 +0000
Message-ID: <371349.patch.d4b5a6b19cba@nixpkgs.nixlore.dev>
In-Reply-To: <371349@nixpkgs.nixlore.dev>
References: <371349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371349/commits/d4b5a6b19cba85c0cf40199b2997987757447003
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/maskprocessor/package.nix | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ma/maskprocessor/package.nix

diff --git a/pkgs/by-name/ma/maskprocessor/package.nix b/pkgs/by-name/ma/maskprocessor/package.nix
new file mode 100644
index 000000000000..f6eb9ab8194e
--- /dev/null
+++ b/pkgs/by-name/ma/maskprocessor/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "maskprocessor";
+  version = "0.73";
+
+  src = fetchFromGitHub {
+    owner = "hashcat";
+    repo = "maskprocessor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LVtMz5y0PbKKuc92W5xW0C84avigR7vS1XL/aXkUYe8=";
+  };
+
+  # upstream Makefile is terrible, this simplifies everything.
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -o maskprocessor src/mp.c -W -Wall -std=c99 -O2 -s -DLINUX
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm544 -t $out/bin maskprocessor
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/hashcat/maskprocessor";
+    description = "High-Performance word generator with a per-position configureable charset";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    changelog = "https://github.com/hashcat/maskprocessor/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "maskprocessor";
+  };
+})
