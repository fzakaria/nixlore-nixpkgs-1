From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] removing support for mathcomp-infotheo 0.6.0 again. mathcomp-infotheo depends on mathcomp-analysis which does not have an upper bound on its dependency of hierarchy builder. yet mathcomp-infotheo 0.6.0 has an additional explicit dependency on hierarchy builder for only 1.5.0.
Date: Wed, 31 Jan 2024 13:38:04 +0000
Message-ID: <285276.patch.ccd9331220b9@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276/commits/ccd9331220b9dc5741f0a397298777a63349ee93
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-infotheo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index a526d98bc6f4..bee23bfa8a54 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -6,11 +6,9 @@ mkCoqDerivation {
   owner = "affeldt-aist";
   inherit version;
   defaultVersion = with lib.versions; lib.switch [ coq.version mathcomp-analysis.version] [
-    { cases = [ (range "8.17" "8.18") (range "0.6.6" "0.7.0") ]; out = "0.6.0"; }
     { cases = [ "8.17"                (range "0.6.0" "0.7.0") ]; out = "0.5.2"; }
     { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.5") ]; out = "0.5.1"; }
   ] null;
-  release."0.6.0".sha256 = "sha256-Uad9lmr4SSp7fYKJ+LEXU0C88mnu5aBLrUw05MPBl8g=";
   release."0.5.1".sha256 = "sha256-yBBl5l+V+dggsg5KM59Yo9CULKog/xxE8vrW+ZRnX7Y=";
   release."0.5.2".sha256 = "sha256-8WAnAV53c0pMTdwj8XcUDUkLZbpUgIQbEOgOb63uHQA=";
 
