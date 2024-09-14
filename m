From: =?utf-8?q?=C3=89lise?= <elise@souche.one>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.vscoq-language-server:_2.1.4_=E2=86=92_?= =?utf-8?q?2.1.7?=
Date: Sat, 14 Sep 2024 17:32:56 +0000
Message-ID: <341885.patch.37cb654eb2b9@nixpkgs.nixlore.dev>
In-Reply-To: <341885@nixpkgs.nixlore.dev>
References: <341885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341885/commits/37cb654eb2b9d31c9426eeac7f1f4208c3513c3a
X-GitHub-Login: elisesouche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates vscoq from 2.1.4 to 2.1.7. This does not introduce a new Coq
version range.
---
 .../development/coq-modules/vscoq-language-server/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
index b9cdb622d9ca..35bccb08c015 100644
--- a/pkgs/development/coq-modules/vscoq-language-server/default.nix
+++ b/pkgs/development/coq-modules/vscoq-language-server/default.nix
@@ -3,7 +3,7 @@
 
 let ocamlPackages = coq.ocamlPackages;
     defaultVersion = with lib.versions; lib.switch coq.coq-version [
-      { case = range "8.18" "8.20"; out = "2.1.4"; }
+      { case = range "8.18" "8.20"; out = "2.1.7"; }
       { case = range "8.18" "8.19"; out = "2.1.2"; }
       { case = isEq "8.18"; out = "2.0.3+coq8.18"; }
     ] null;
@@ -15,6 +15,8 @@ let ocamlPackages = coq.ocamlPackages;
       release."2.1.2".sha256 = "sha256-GloY68fLmIv3oiEGNWwmgKv1CMAReBuXzMTUsKOs328=";
       release."2.1.4".rev = "v2.1.4";
       release."2.1.4".sha256 = "sha256-Vwve1sCg5OsGmhDLlOyGCwP6A8g618IzD79vLPw/JtQ=";
+      release."2.1.7".rev = "v2.1.7";
+      release."2.1.7".sha256 = "sha256-HsLv2ziPIUK6Q5/xz8ZvaGWggUCK1AKv47U5M7SCcKU=";
       inherit location; });
     fetched = fetch (if version != null then version else defaultVersion);
 in
