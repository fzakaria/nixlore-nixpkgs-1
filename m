From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-notifications: substituteInPlace prefer --replace-fail
Date: Wed, 25 Sep 2024 19:11:22 +0000
Message-ID: <344506.patch.a0326554232a@nixpkgs.nixlore.dev>
In-Reply-To: <344506@nixpkgs.nixlore.dev>
References: <344506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344506/commits/a0326554232a57ed1eeee5a4e8008f52ccc0042b
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-notifications/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
index e0cb2c4996ac..baf2dda64bed 100644
--- a/pkgs/by-name/co/cosmic-notifications/package.nix
+++ b/pkgs/by-name/co/cosmic-notifications/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
+    substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
   '';
 
   nativeBuildInputs = [ just which pkg-config makeBinaryWrapper ];
