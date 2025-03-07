From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] globalping-cli: fix cross compilaton and shell completion generation
Date: Fri, 07 Mar 2025 03:49:24 +0000
Message-ID: <387793.patch.5d6fe307de6a@nixpkgs.nixlore.dev>
In-Reply-To: <387793@nixpkgs.nixlore.dev>
References: <387793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387793/commits/5d6fe307de6adc740e3453a8b9d82412b02f682d
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalping-cli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/globalping-cli/package.nix b/pkgs/by-name/gl/globalping-cli/package.nix
index 9ac4cb42b6e1..f03276735a3c 100644
--- a/pkgs/by-name/gl/globalping-cli/package.nix
+++ b/pkgs/by-name/gl/globalping-cli/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, nix-update-script }:
+{ lib, buildGoModule, fetchFromGitHub, stdenv, installShellFiles, nix-update-script }:
 
 buildGoModule rec {
   pname = "globalping-cli";
@@ -39,7 +39,8 @@ buildGoModule rec {
     [ "-skip=^${builtins.concatStringsSep "|^" skippedTests}" ];
 
   postInstall = ''
-    mv $out/bin/${pname} $out/bin/globalping
+    mv $out/bin/globalping-cli $out/bin/globalping
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd globalping \
       --bash <($out/bin/globalping completion bash) \
       --fish <($out/bin/globalping completion fish) \
