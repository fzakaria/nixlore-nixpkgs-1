From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: add libGL to wrapped qt app
Date: Sat, 01 Feb 2025 07:35:45 +0000
Message-ID: <378464.patch.382a64a5b075@nixpkgs.nixlore.dev>
In-Reply-To: <378464@nixpkgs.nixlore.dev>
References: <378464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378464/commits/382a64a5b0752bd34b2a01d8728dddeba4d6fe66
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 23e93e8fdf2f..d17598df84da 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -375,7 +375,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the source code (see postPatch).
     + optionalString (!headless && !enableHardening) ''
       wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
-         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
+         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL vulkan-loader ]}"
     '';
 
   passthru = {
