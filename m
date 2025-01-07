From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] remove rec
Date: Tue, 07 Jan 2025 11:34:26 +0000
Message-ID: <371759.patch.e5c0fa35658d@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/e5c0fa35658d145a81fc614f0ca247dd728e0333
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index d99843796c92..8c2ab1085e70 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -42,11 +42,12 @@ let
   };
 
   vcvRackSdk = if enableVCVRack then (srcOnly pkgs.vcv-rack) else null;
-
-in
-stdenv.mkDerivation rec {
   pname = "airwin2rack";
   version = "2.13.0";
+in
+stdenv.mkDerivation {
+  inherit pname;
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "baconpaul";
