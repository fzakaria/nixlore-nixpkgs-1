From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] coqPackages.vcfloat: 2.2 -> 2.3
Date: Tue, 11 Feb 2025 16:49:52 +0000
Message-ID: <381221.patch.56ddde95f02b@nixpkgs.nixlore.dev>
In-Reply-To: <381221@nixpkgs.nixlore.dev>
References: <381221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381221/commits/56ddde95f02bfe73435dd10b61562ba98478c7f8
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/vcfloat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/coq-modules/vcfloat/default.nix b/pkgs/development/coq-modules/vcfloat/default.nix
index 7e9aca3ea7d9..099efcfc6bb9 100644
--- a/pkgs/development/coq-modules/vcfloat/default.nix
+++ b/pkgs/development/coq-modules/vcfloat/default.nix
@@ -21,6 +21,10 @@ let
     defaultVersion =
       with lib.versions;
       lib.switch coq.coq-version [
+        {
+          case = isEq "8.20";
+          out = "2.3";
+        }
         {
           case = isEq "8.19";
           out = "2.2";
@@ -30,6 +34,7 @@ let
           out = "2.1.1";
         }
       ] null;
+    release."2.3".sha256 = "sha256-fV7w/kYTpcBxrHFzEvx+eydDHbGH05/seucrgSjKK3w=";
     release."2.2".sha256 = "sha256-PyMm84ZYh+dOnl8Kk2wlYsQ+S/d1Hsp6uv2twTedEPg=";
     release."2.1.1".sha256 = "sha256-bd/XSQhyFUAnSm2bhZEZBWB6l4/Ptlm9JrWu6w9BOpw=";
     releaseRev = v: "v${v}";
