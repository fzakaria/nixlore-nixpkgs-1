From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapcraft: don't override pydantic
Date: Wed, 24 Jul 2024 15:19:46 +0000
Message-ID: <329679.patch.6fd9741c85cd@nixpkgs.nixlore.dev>
In-Reply-To: <329679@nixpkgs.nixlore.dev>
References: <329679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329679/commits/6fd9741c85cd7751d3d0e5e06173510c2caed358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapcraft/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index 396d81826841..1af08c97fd1a 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -13,7 +13,6 @@
 let
   python = python3.override {
     packageOverrides = self: super: {
-      pydantic = self.pydantic_1;
       pydantic-yaml = super.pydantic-yaml.overridePythonAttrs (old: rec {
         version = "0.11.2";
         src = fetchFromGitHub {
@@ -30,10 +29,6 @@ let
           types-deprecated
         ];
       });
-      versioningit = super.versioningit.overridePythonAttrs (old: rec {
-        # incompatible with pydantic_1
-        doCheck = false;
-      });
     };
   };
 in
