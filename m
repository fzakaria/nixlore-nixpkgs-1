From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apko: fix version check not running due to typo
Date: Mon, 14 Jul 2025 02:20:37 +0000
Message-ID: <424975.patch.5840983fec06@nixpkgs.nixlore.dev>
In-Reply-To: <424975@nixpkgs.nixlore.dev>
References: <424975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424975/commits/5840983fec06fa5a9526d6a8326425184156f313
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small typo that slipped through the review of 3c7c5d868bd56b90051368427fbfa84d56225e45
causing the hook to not actually run.
---
 pkgs/by-name/ap/apko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index ada9a015e6c2..e64b039405aa 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -79,7 +79,7 @@ buildGoModule (finalAttrs: {
         --zsh <(${apko}/bin/apko completion zsh)
     '';
 
-  nativeCheckInstallInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
