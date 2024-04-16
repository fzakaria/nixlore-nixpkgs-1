From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/41] haskellPackages.lsql-csv: lift overly strict upper bounds
Date: Tue, 16 Apr 2024 21:45:02 +0000
Message-ID: <304640.patch.2b3f8cc207fe@nixpkgs.nixlore.dev>
In-Reply-To: <304640@nixpkgs.nixlore.dev>
References: <304640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304640/commits/2b3f8cc207fe9ebcb6219849a5f89a606646ccd8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be resolved in the next version released to hackage though!
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6fdbda02c4d1..fd0fcc446475 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1585,6 +1585,9 @@ self: super: {
     '';
   }) (doJailbreak super.jsaddle-dom);
 
+  # Too strict upper bounds on text
+  lsql-csv = doJailbreak super.lsql-csv;
+
   reflex-dom = lib.pipe super.reflex-dom [
       (appendPatch
         (fetchpatch {
