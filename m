From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake: configure nix fmt
Date: Mon, 08 Jul 2024 16:02:25 +0000
Message-ID: <325575.patch.199bd51a4330@nixpkgs.nixlore.dev>
In-Reply-To: <325575@nixpkgs.nixlore.dev>
References: <325575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325575/commits/199bd51a4330e6577717223ab454053da50f17f4
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 flake.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/flake.nix b/flake.nix
index b22cf56a9b5f..c09a81e7248c 100644
--- a/flake.nix
+++ b/flake.nix
@@ -92,6 +92,9 @@
         })
       );
 
+      # Allows the RFC 166 formatter to be run by just using nix fmt.
+      formatter = forAllSystems (system: self.legacyPackages.${system}.nixfmt-rfc-style);
+
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
 
