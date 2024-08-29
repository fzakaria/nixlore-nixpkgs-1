From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/printing: inherit lib
Date: Thu, 29 Aug 2024 14:29:16 +0000
Message-ID: <338193.patch.2e48883fc47b@nixpkgs.nixlore.dev>
In-Reply-To: <338193@nixpkgs.nixlore.dev>
References: <338193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338193/commits/2e48883fc47b43ecdc035d1142c263febcfce61c
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/printing.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index f8bad5e8638f..c612345e9583 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -6,9 +6,13 @@ import ./make-test-python.nix (
 , ...
 }:
 
+let
+  inherit (pkgs) lib;
+in
+
 {
   name = "printing";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ domenkozar matthewbauer ];
   };
 
