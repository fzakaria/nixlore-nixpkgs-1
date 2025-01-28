From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librsvg: Fix update script
Date: Tue, 28 Jan 2025 00:19:51 +0000
Message-ID: <377446.patch.97224a51cb65@nixpkgs.nixlore.dev>
In-Reply-To: <377446@nixpkgs.nixlore.dev>
References: <377446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377446/commits/97224a51cb653a21d8a76e52412d4e72abc9d361
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was missed in cace2b6eae83f813290074bc572ade8dff09c4fe
---
 pkgs/development/libraries/librsvg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 78f83a9a9d0f..4be391239d5e 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
                   nix
                 ]
               }
-              update-source-version librsvg --ignore-same-version --source-key=cargoDeps > /dev/null
+              update-source-version librsvg --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
             ''
           ];
           # Experimental feature: do not copy!
