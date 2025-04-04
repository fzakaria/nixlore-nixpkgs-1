From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opkssh: 0.3.0 -> 0.4.0
Date: Fri, 04 Apr 2025 20:41:18 +0000
Message-ID: <396121.patch.172e0b23cb09@nixpkgs.nixlore.dev>
In-Reply-To: <396121@nixpkgs.nixlore.dev>
References: <396121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396121/commits/172e0b23cb09da3644f3af4710a429bc2297fd5f
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openpubkey/opkssh/releases/tag/v0.4.0
---
 pkgs/by-name/op/opkssh/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
index 5b675880a748..d14902d97469 100644
--- a/pkgs/by-name/op/opkssh/package.nix
+++ b/pkgs/by-name/op/opkssh/package.nix
@@ -8,23 +8,29 @@
 
 buildGoModule (finalAttrs: {
   pname = "opkssh";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "openpubkey";
     repo = "opkssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RtTo/wj4v+jtJ4xZJD0YunKtxT7zZ1esgJOSEtxnLOg=";
+    hash = "sha256-bOE6HdS0J2LTa/gup04ioIfhEQfW2FJlkW2MU81io08=";
   };
 
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
-  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
+  vendorHash = "sha256-0drdEGX9ImoA0yKCNyEYD/HewTc9Q+uClEKGFTkK4Ek=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   versionCheckProgramArg = "--version";
+
+  # remove integration tests, because they want to spin up container
+  preCheck = ''
+    rm -rf test/integration
+  '';
+
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
