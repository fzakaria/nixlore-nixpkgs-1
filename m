From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gum: fix cross compilation
Date: Sat, 07 Sep 2024 07:27:20 +0000
Message-ID: <340268.patch.75d4a4b0fbbf@nixpkgs.nixlore.dev>
In-Reply-To: <340268@nixpkgs.nixlore.dev>
References: <340268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340268/commits/75d4a4b0fbbfdd67b2558afe1c8c19f99b4c462f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gum/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gum/default.nix b/pkgs/applications/misc/gum/default.nix
index d5f6bcbd99ca..387085165503 100644
--- a/pkgs/applications/misc/gum/default.nix
+++ b/pkgs/applications/misc/gum/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, installShellFiles, fetchFromGitHub }:
+{ lib, stdenv, buildGoModule, installShellFiles, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "gum";
@@ -22,6 +22,7 @@ buildGoModule rec {
   postInstall = ''
     $out/bin/gum man > gum.1
     installManPage gum.1
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gum \
       --bash <($out/bin/gum completion bash) \
       --fish <($out/bin/gum completion fish) \
