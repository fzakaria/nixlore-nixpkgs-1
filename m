From: "Juan Pablo Ruiz-Rosero" <juanpablo.ruiz@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.deviceTree: update doc
Date: Thu, 07 Mar 2024 07:51:52 +0000
Message-ID: <293983.patch.7245182a42b3@nixpkgs.nixlore.dev>
In-Reply-To: <293983@nixpkgs.nixlore.dev>
References: <293983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293983/commits/7245182a42b374ff8ff5903a4da4dc39bbd0dfba
X-GitHub-Login: jpruiz84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update documentation with link to the overlay notes
that describe the format needed for the overlay.

Also, updated the dtbText example with an overlay
that follows the right format.

Signed-off-by: Juan Pablo Ruiz <juanpablo.ruiz@unikie.com>
---
 nixos/modules/hardware/device-tree.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 6ab13c0eb709..135c559426c7 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -28,6 +28,8 @@ let
         description = lib.mdDoc ''
           Path to .dts overlay file, overlay is applied to
           each .dtb file matching "compatible" of the overlay.
+          The overlay must follow the overlay fortmat described
+          in [overlay notes](https://www.kernel.org/doc/Documentation/devicetree/overlay-notes.txt)
         '';
         default = null;
         example = literalExpression "./dts/overlays.dts";
@@ -39,18 +41,20 @@ let
         description = lib.mdDoc ''
           Literal DTS contents, overlay is applied to
           each .dtb file matching "compatible" of the overlay.
+          The overlay must follow the overlay fortmat described
+          in [overlay notes](https://www.kernel.org/doc/Documentation/devicetree/overlay-notes.txt)
         '';
         example = ''
           /dts-v1/;
           /plugin/;
-          / {
-                  compatible = "raspberrypi";
-          };
-          &{/soc} {
-                  pps {
-                          compatible = "pps-gpio";
-                          status = "okay";
+          /{
+              compatible = "brcm,bcm2711";
+              fragment@0 {
+                  target = <&i2c1>;
+                  __overlay__ {
+                      status = "okay";
                   };
+              };
           };
         '';
       };
