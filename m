From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixVersions.nix_2_26: Add libs to propagated-build-inputs
Date: Sun, 16 Mar 2025 20:12:43 +0000
Message-ID: <390479.patch.fbe38e860e3a@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/fbe38e860e3adc013d9966ff538adef9b41a4d34
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 375ef884db98a8147896f2e623155b5dd8a72422)
---
 pkgs/tools/package-management/nix/2_26/packaging/everything.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
index 354eeef8f57f..0ff50ab5862c 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Custom files
       echo $libs >> $dev/nix-support/propagated-build-inputs
-      echo ${nix-cli} >> $dev/nix-support/propagated-build-inputs
+      echo ${nix-cli} ${lib.escapeShellArgs devPaths} >> $dev/nix-support/propagated-build-inputs
 
       # Merged outputs
       lndir ${nix-cli} $out
