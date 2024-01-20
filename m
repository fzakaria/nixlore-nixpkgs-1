From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] csvkit: remove sqlalchemy_1_4 pinning
Date: Sat, 20 Jan 2024 13:55:07 +0000
Message-ID: <282340.patch.468d8ecb02d3@nixpkgs.nixlore.dev>
In-Reply-To: <282340@nixpkgs.nixlore.dev>
References: <282340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282340/commits/468d8ecb02d3f109369460bd05870d44acc66090
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvkit/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/cs/csvkit/package.nix b/pkgs/by-name/cs/csvkit/package.nix
index 893d4a00327d..ea158b5b1ac7 100644
--- a/pkgs/by-name/cs/csvkit/package.nix
+++ b/pkgs/by-name/cs/csvkit/package.nix
@@ -6,11 +6,7 @@
 let
   pname = "csvkit";
   version = "1.2.0";
-  pythonEnv = python3.override {
-    packageOverrides = self: super: {
-      sqlalchemy = super.sqlalchemy_1_4;
-    };
-  };
+  pythonEnv = python3;
 in
 pythonEnv.pkgs.buildPythonApplication {
   inherit pname version;
