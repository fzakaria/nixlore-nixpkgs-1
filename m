From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] optinix: enable auto-update with nix-update
Date: Wed, 19 Feb 2025 04:33:54 +0000
Message-ID: <383244.patch.dc080d6cf645@nixpkgs.nixlore.dev>
In-Reply-To: <383244@nixpkgs.nixlore.dev>
References: <383244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383244/commits/dc080d6cf6459ae15c430696702be4896134b4e1
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ask the bot to do the bumps.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/op/optinix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
index 1f0e0466b5f9..221b72130dae 100644
--- a/pkgs/by-name/op/optinix/package.nix
+++ b/pkgs/by-name/op/optinix/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   buildGoModule,
   installShellFiles,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "optinix";
@@ -11,7 +12,7 @@ buildGoModule rec {
   src = fetchFromGitLab {
     owner = "hmajid2301";
     repo = "optinix";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-OuzLTygfJj1ILT0lAcBC28vU5YLuq0ErZHsLHoQNWBA=";
   };
 
@@ -31,6 +32,8 @@ buildGoModule rec {
       --zsh <($out/bin/optinix completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for searching options in Nix";
     homepage = "https://gitlab.com/hmajid2301/optinix";
