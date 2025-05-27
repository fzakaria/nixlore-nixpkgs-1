From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] ocamlPackages.graphql-cohttp: patch Cohttp.Response.make call
Date: Tue, 27 May 2025 20:10:17 +0000
Message-ID: <411517.patch.2cdac195acef@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/2cdac195acef474353b26f466b173a617d2f0c1b
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/graphql/cohttp.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/graphql/cohttp.nix b/pkgs/development/ocaml-modules/graphql/cohttp.nix
index 52d2aa6d5e5f..c60745b23cd3 100644
--- a/pkgs/development/ocaml-modules/graphql/cohttp.nix
+++ b/pkgs/development/ocaml-modules/graphql/cohttp.nix
@@ -36,6 +36,11 @@ buildDunePackage rec {
 
   doCheck = true;
 
+  postPatch = ''
+    substituteInPlace graphql-cohttp/src/graphql_websocket.ml \
+      --replace-fail "~flush:true ()" "~version:\`HTTP_1_1 ()"
+  '';
+
   meta = graphql.meta // {
     description = "Run GraphQL servers with “cohttp”";
   };
