From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] coqPackages.ssprove: 0.2.3 -> 0.2.4
Date: Tue, 15 Apr 2025 12:33:41 +0000
Message-ID: <398851.patch.2ddc04df7e9d@nixpkgs.nixlore.dev>
In-Reply-To: <398851@nixpkgs.nixlore.dev>
References: <398851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398851/commits/2ddc04df7e9dc20572bbe3356c9d7ad9a42858d1
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index 6212990e8cc4..b1a26558a0bd 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -22,6 +22,13 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        {
+          cases = [
+            (range "8.18" "9.0")
+            (range "2.3.0" "2.4.0")
+          ];
+          out = "0.2.4";
+        }
         {
           cases = [
             (range "8.18" "8.20")
@@ -55,6 +62,7 @@
 
   releaseRev = v: "v${v}";
 
+  release."0.2.4".sha256 = "sha256-uglr47aDgSkKi2JyVyN+2BrokZISZUAE8OUylGjy7ds=";
   release."0.2.3".sha256 = "sha256-Y3dmNIF36IuIgrVILteofOv8e5awKfq93S4YN7enswI=";
   release."0.2.2".sha256 = "sha256-tBF8equJd6hKZojpe+v9h6Tg9xEnMTVFgOYK7ZnMfxk=";
   release."0.2.1".sha256 = "sha256-X00q5QFxdcGWeNqOV/PLTOqQyyfqFEinbGUTO7q8bC4=";
