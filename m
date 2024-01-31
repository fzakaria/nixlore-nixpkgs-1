From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] relaxing infotheo constraints
Date: Wed, 31 Jan 2024 13:38:05 +0000
Message-ID: <285276.patch.213143761ba4@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276/commits/213143761ba4dab30e33c78d6b4d667fb72f9359
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-infotheo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index bee23bfa8a54..55424af0560a 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -6,7 +6,7 @@ mkCoqDerivation {
   owner = "affeldt-aist";
   inherit version;
   defaultVersion = with lib.versions; lib.switch [ coq.version mathcomp-analysis.version] [
-    { cases = [ "8.17"                (range "0.6.0" "0.7.0") ]; out = "0.5.2"; }
+    { cases = [ (isGe "8.17")         (isGe "0.6.0")          ]; out = "0.5.2"; }
     { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.5") ]; out = "0.5.1"; }
   ] null;
   release."0.5.1".sha256 = "sha256-yBBl5l+V+dggsg5KM59Yo9CULKog/xxE8vrW+ZRnX7Y=";
