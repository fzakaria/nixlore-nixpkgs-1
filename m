From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/ocaml-modules/memprof-limits/default.nix
Date: Mon, 10 Jun 2024 13:42:53 +0000
Message-ID: <318800.patch.e8ce6e1823c0@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800/commits/e8ce6e1823c0aa2240e95fd24d200d5a1af3bf55
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/memprof-limits/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index b5ce46d562c2..768c04487282 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage, fetchFromGitLab, ocaml }:
 
-if (lib.versionOlder ocaml.version "5.0.0") then
+if !(lib.versionOlder ocaml.version "5.0.0") then
   throw "memprof-limits is not available for OCaml ${ocaml.version}"
 else
   buildDunePackage rec {
