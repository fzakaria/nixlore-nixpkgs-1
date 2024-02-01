From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] coqPackages.mathcomp-analysis: 0.6.6 -> 1.0.0
Date: Thu, 01 Feb 2024 05:23:09 +0000
Message-ID: <285276.c1920538056@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276#issuecomment-1920538056
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please relax the constraints of `infotheo` accordingly, e.g.:
~~~
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -6,8 +6,8 @@ mkCoqDerivation {
   owner = "affeldt-aist";
   inherit version;
   defaultVersion = with lib.versions; lib.switch [ coq.version mathcomp-analysis.version] [
-    { cases = [ (isGe "8.17") (isGe "0.6.0") ];                  out = "0.5.2"; }
-    { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.5") ]; out = "0.5.1"; }
+    { cases = [ (isGe "8.17")         (isGe "0.6.0") ];          out = "0.5.2"; }
+    { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.7") ];   out = "0.5.1"; }
   ] null;
~~~
