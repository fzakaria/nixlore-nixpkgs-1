From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] add TODO for doing mschwaig's method properly
Date: Mon, 11 Dec 2023 15:09:32 +0000
Message-ID: <273567.patch.a47d8f703351@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/a47d8f70335150cd152ee5bd14f1caee6defed36
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 313b630d928d..a5d83fdf99b5 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -47,6 +47,7 @@ let
         ${optionalString (config.secureboot.privateKeyFile != null) "--key ${config.secureboot.privateKeyFile}"} \
         ${file}
     '';
+    # TODO: validate that the signed thing is the same as the original
     verifyDrv = pkgs.runCommand "${name}-signed-verified" {
       nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ];
       passthru.unsigned = file;
