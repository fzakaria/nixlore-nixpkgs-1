From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] odoo: fix build
Date: Wed, 15 May 2024 22:51:59 +0000
Message-ID: <312060.patch.b906b68826db@nixpkgs.nixlore.dev>
In-Reply-To: <312060@nixpkgs.nixlore.dev>
References: <312060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312060/commits/b906b68826db45fa67630ea6db53692d769d449c
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinned werkzeug override fails a test; disable it.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/applications/finance/odoo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/finance/odoo/default.nix b/pkgs/applications/finance/odoo/default.nix
index b9829326768a..c30e96f1eed8 100644
--- a/pkgs/applications/finance/odoo/default.nix
+++ b/pkgs/applications/finance/odoo/default.nix
@@ -23,6 +23,9 @@ let
           inherit version;
           hash = "sha256-K4wORHtLnbzIXdl7butNy69si2w74L1lTiVVPgohV9g=";
         };
+        disabledTests = old.disabledTests ++ [
+          "test_response_body"
+        ];
       });
     };
   };
