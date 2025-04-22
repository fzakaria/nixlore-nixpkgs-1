From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowall: 0.2.0 > 0.2.1
Date: Tue, 22 Apr 2025 20:09:06 +0000
Message-ID: <400919.patch.a78b73aefd64@nixpkgs.nixlore.dev>
In-Reply-To: <400919@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919/commits/a78b73aefd641e32fda3dfca97905e3c17db6dc3
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowall/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
index 581840505d15..52560b3b6a92 100644
--- a/pkgs/by-name/go/gowall/package.nix
+++ b/pkgs/by-name/go/gowall/package.nix
@@ -4,22 +4,28 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
   pname = "gowall";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "Achno";
     repo = "gowall";
     rev = "v${version}";
-    hash = "sha256-QKukWA8TB0FoNHu0Wyco55x4oBY+E33qdoT/SaXW6DE=";
+    hash = "sha256-fgO4AoyHR51zD86h75b06BXV0ONlFfHdBvxfJvcD7J8=";
   };
 
-  vendorHash = "sha256-H2Io1K2LEFmEPJYVcEaVAK2ieBrkV6u+uX82XOvNXj4=";
+  vendorHash = "sha256-V/VkbJZIzy4KlEPtlTTqdUIPG6lKD+XidNM0NWpATbk=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    # using writableTmpDirAsHomeHook to prevent issues when creating config dir for shell completions
+    writableTmpDirAsHomeHook
+  ];
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gowall \
       --bash <($out/bin/gowall completion bash) \
@@ -27,6 +33,8 @@ buildGoModule rec {
       --zsh <($out/bin/gowall completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/Achno/gowall/releases/tag/v${version}";
     description = "Tool to convert a Wallpaper's color scheme / palette";
@@ -36,6 +44,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       crem
       emilytrau
+      FKouhai
     ];
   };
 }
