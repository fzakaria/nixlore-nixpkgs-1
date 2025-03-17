From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/image: fix error message
Date: Mon, 17 Mar 2025 12:46:43 +0000
Message-ID: <390658.patch.33a3522fd88c@nixpkgs.nixlore.dev>
In-Reply-To: <390658@nixpkgs.nixlore.dev>
References: <390658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390658/commits/33a3522fd88c952cb17775bbae1471b617401346
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a module is not found, it did not show the intended error message
`The module ... does not exist`, but rather `path ... does not exist`.
---
 nixos/modules/image/images.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 3f57b2dcf606..f3cdde327d36 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -47,7 +47,10 @@ let
         let
           module = ../. + "/installer/sd-card/sd-image-${pkgs.targetPlatform.qemuArch}.nix";
         in
-        if builtins.pathExists module then [ module ] else throw "The module ${module} does not exist.";
+        if builtins.pathExists module then
+          [ module ]
+        else
+          throw "The module ${toString module} does not exist.";
     };
     kexec = ../installer/netboot/netboot-minimal.nix;
   };
