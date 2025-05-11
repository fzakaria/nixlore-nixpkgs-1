From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kde-pim: include kcontacts for merkuro's widgets
Date: Sun, 11 May 2025 16:59:33 +0000
Message-ID: <406220.patch.b6c615196e15@nixpkgs.nixlore.dev>
In-Reply-To: <406220@nixpkgs.nixlore.dev>
References: <406220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406220/commits/b6c615196e151edb50091ff08d88c4d696c7b18d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using Merkuro in Plasma 6, the 'Contacts' widget will automatically
be added to the default panel. Unfortunately, it does not work unless
`kdePackages.kcontacts` is also present in the environment. This adds
the dependency if Plasma 6 is also enabled alongside Merkuro.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/programs/kde-pim.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
index d0acaddd4b87..f00a316f20ff 100644
--- a/nixos/modules/programs/kde-pim.nix
+++ b/nixos/modules/programs/kde-pim.nix
@@ -33,8 +33,14 @@ in
       ++ lib.optionals cfg.kontact [
         kontact
       ]
-      ++ lib.optionals cfg.merkuro [
-        merkuro
-      ];
+      ++ lib.optionals cfg.merkuro (
+        [
+          merkuro
+        ]
+        # Only needed when using the Merkuro Contacts widget in Plasma.
+        ++ lib.optionals config.services.desktopManager.plasma6.enable [
+          kcontacts
+        ]
+      );
   };
 }
