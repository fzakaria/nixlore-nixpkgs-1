From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.forbiddenfruit: fix license
Date: Tue, 04 Jun 2024 11:45:07 +0000
Message-ID: <317170.patch.c24370a692f8@nixpkgs.nixlore.dev>
In-Reply-To: <317170@nixpkgs.nixlore.dev>
References: <317170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317170/commits/c24370a692f862e44e3cfcd21c86e7d00c3e4a02
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see
https://github.com/clarete/forbiddenfruit/blob/177e4d0947334dc73137f731d199639945d29ca8/setup.py#L68-L71
---
 pkgs/development/python-modules/forbiddenfruit/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/forbiddenfruit/default.nix b/pkgs/development/python-modules/forbiddenfruit/default.nix
index c79cab382481..a9222152c26e 100644
--- a/pkgs/development/python-modules/forbiddenfruit/default.nix
+++ b/pkgs/development/python-modules/forbiddenfruit/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Patch python built-in objects";
     homepage = "https://github.com/clarete/forbiddenfruit";
-    license = licenses.mit;
+    license = with licenses; [
+      mit
+      gpl3Plus
+    ];
   };
 }
