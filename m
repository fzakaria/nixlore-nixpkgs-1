From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image/images: fix sd-card image on aarch64
Date: Fri, 10 Jan 2025 23:24:08 +0000
Message-ID: <372783.patch.54632790fbd6@nixpkgs.nixlore.dev>
In-Reply-To: <372783@nixpkgs.nixlore.dev>
References: <372783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372783/commits/54632790fbd6e717db81ed2d98e295922e8e7cbf
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by using qemuArch, not linuxArch. The former is "aarch64",
while the later is "arm64" on such machines.
---
 nixos/modules/image/images.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 84e364818adc..b693f3b51e5e 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -51,7 +51,7 @@ let
     sd-card = [
       (
         let
-          module = ../. + "/installer/sd-card/sd-image-${pkgs.targetPlatform.linuxArch}.nix";
+          module = ../. + "/installer/sd-card/sd-image-${pkgs.targetPlatform.qemuArch}.nix";
         in
         if builtins.pathExists module then module else throw "The module ${module} does not exist."
       )
