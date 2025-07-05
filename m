From: "aileot" <46470475+aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gibo: add updateScript
Date: Sat, 05 Jul 2025 09:31:59 +0000
Message-ID: <422670.patch.55d480bc57c7@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670/commits/55d480bc57c7521c5ac288d643c747dfbaf13617
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gibo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index ec59708fcd54..06531674971b 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   installShellFiles,
 }:
 buildGoModule (finalAttrs: {
@@ -40,6 +41,8 @@ buildGoModule (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/simonwhitaker/gibo";
     license = lib.licenses.unlicense;
