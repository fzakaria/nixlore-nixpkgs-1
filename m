From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] k6: use stdenv.buildPlatform.canExecute
Date: Mon, 21 Oct 2024 09:41:20 +0000
Message-ID: <350195.patch.1ea118d88f03@nixpkgs.nixlore.dev>
In-Reply-To: <350195@nixpkgs.nixlore.dev>
References: <350195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350195/commits/1ea118d88f03b65924e1fb95c18bc81bca8807f4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/k6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
index 291c28c0bf25..48ea4c103f31 100644
--- a/pkgs/development/tools/k6/default.nix
+++ b/pkgs/development/tools/k6/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
     $out/bin/k6 version | grep ${version} > /dev/null
   '';
 
-  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd k6 \
       --bash <($out/bin/k6 completion bash) \
       --fish <($out/bin/k6 completion fish) \
