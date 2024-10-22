From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] guestfs-tools: fix build
Date: Tue, 22 Oct 2024 08:57:56 +0000
Message-ID: <350431.patch.012e588480eb@nixpkgs.nixlore.dev>
In-Reply-To: <350431@nixpkgs.nixlore.dev>
References: <350431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350431/commits/012e588480eb0bf9ac51991afda957a1a8bfbf27
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml was unpinned in #349339, but gettext is only available for OCaml < 5.0.
---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index fab60f9832b7..f10f837c11c8 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -55,9 +55,7 @@ stdenv.mkDerivation rec {
   ]) ++
   (with ocamlPackages; [
     findlib
-    gettext-stub
     ocaml
-    ocaml_gettext
     ounit2
   ]);
 
