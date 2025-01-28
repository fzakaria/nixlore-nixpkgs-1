From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aichat: 0.26.0 -> 0.27.0
Date: Tue, 28 Jan 2025 08:01:50 +0000
Message-ID: <377502.patch.658223734f6d@nixpkgs.nixlore.dev>
In-Reply-To: <377502@nixpkgs.nixlore.dev>
References: <377502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377502/commits/658223734f6de9e0a98b6e10e4431b18bf125f59
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aichat/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ai/aichat/package.nix b/pkgs/by-name/ai/aichat/package.nix
index bb971c677d45..99f68b753963 100644
--- a/pkgs/by-name/ai/aichat/package.nix
+++ b/pkgs/by-name/ai/aichat/package.nix
@@ -5,20 +5,21 @@
 , fetchFromGitHub
 , pkg-config
 , installShellFiles
+,  versionCheckHook
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "aichat";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "aichat";
     rev = "v${version}";
-    hash = "sha256-Hqrwko/HZTHlKzXuqm835fpygOO9wsQx1XkJddH/EUc=";
+    hash = "sha256-rKvnbauJpyZnJuLtGSjJKwe9wy/y/KLPyorH5u9t0H8=";
   };
 
-  cargoHash = "sha256-4CcwzaPIO+upISizpXHGYfKh9YD4foJAqx7TGgLCHZI=";
+  cargoHash = "sha256-++UXa5moUc7fhK2GJHm8bvvpBeL2MfRav7OnPldpsZ4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -35,11 +36,16 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion ./scripts/completions/aichat.{bash,fish,zsh}
   '';
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
     description = "Use GPT-4(V), Gemini, LocalAI, Ollama and other LLMs in the terminal";
     homepage = "https://github.com/sigoden/aichat";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mwdomino ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mwdomino ];
     mainProgram = "aichat";
   };
 }
