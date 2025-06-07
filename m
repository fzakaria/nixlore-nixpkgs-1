From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.cow: modernized derivation - Removed with lib;
Date: Sat, 07 Jun 2025 08:01:08 +0000
Message-ID: <414675.patch.133517840aa4@nixpkgs.nixlore.dev>
In-Reply-To: <414675@nixpkgs.nixlore.dev>
References: <414675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414675/commits/133517840aa46e03174dd1d4b55ddc8f555bc60c
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
index 3a1faa1ea0f8..5fee7a517f92 100644
--- a/pkgs/development/ocaml-modules/cow/default.nix
+++ b/pkgs/development/ocaml-modules/cow/default.nix
@@ -29,14 +29,14 @@ buildDunePackage rec {
   checkInputs = [ alcotest ];
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Caml on the Web";
     longDescription = ''
       Writing web-applications requires a lot of skills: HTML, XML, JSON and
       Markdown, to name but a few! This library provides OCaml combinators
       for these web formats.
     '';
-    license = licenses.isc;
-    maintainers = [ maintainers.sternenseemann ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
 }
