From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-crx3: add versionCheckHook
Date: Sun, 30 Mar 2025 17:54:16 +0000
Message-ID: <394684.patch.0f3235e9a57b@nixpkgs.nixlore.dev>
In-Reply-To: <394684@nixpkgs.nixlore.dev>
References: <394684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394684/commits/0f3235e9a57b30795bb8ee5760bb67fc70809bd8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-crx3/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/go-crx3/package.nix b/pkgs/by-name/go/go-crx3/package.nix
index 1624a8cd8197..0b7401e7a3a9 100644
--- a/pkgs/by-name/go/go-crx3/package.nix
+++ b/pkgs/by-name/go/go-crx3/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -39,14 +40,10 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/crx3 completion zsh)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/crx3";
+  versionCheckProgramArg = "version";
   doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/crx3 --help >/dev/null
-
-    runHook postInstallCheck
-  '';
 
   passthru.updateScript = nix-update-script { };
 
