From: "Matthias Devlamynck" <matthias.devlamynck@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: fix build
Date: Wed, 10 Jul 2024 10:39:08 +0000
Message-ID: <326091.patch.fb2e1920b2f0@nixpkgs.nixlore.dev>
In-Reply-To: <326091@nixpkgs.nixlore.dev>
References: <326091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326091/commits/fb2e1920b2f0d9970c83e26319f7a1285ecbf2fe
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the generation of bash completion by patching the shebang of
the phpactor script before the generation is excuted.
---
 pkgs/by-name/ph/phpactor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index 2c40203cf047..56574c10ea1f 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -19,6 +19,10 @@ php.buildComposerProject (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  postPatch = ''
+    patchShebangs bin/phpactor
+  '';
+
   postInstall = ''
     installShellCompletion --cmd phpactor \
       --bash <($out/bin/phpactor completion bash)
