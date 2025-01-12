From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:18 +0000
Message-ID: <373307.patch.33b2e84b697c@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/33b2e84b697c5dbaa90f78f7015d37b62484d108
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index d4e73580542b..f00842dcae82 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -2,16 +2,15 @@
   lib,
   mkCoqDerivation,
   coq,
-  version ? null
+  version ? "8.19"
 }:
 mkCoqDerivation {
   pname = "matrix";
   owner = "zhengpushi";
   repo = "CoqMatrix";
   inherit version;  
-  defaultVersion =  with version; switch [ coq.version ] [
-      { cases = [ (range "8.7" "8.18")  "1.11.0" ];             out = "1.0.6"; }
-    ] null;
+  defaultVersion =  "1.0.6";
+
   release = {
     "1.0.6".sha256 = "sha256-XsM3fSstvB6GE5OqT7CFro+RWiYEgJsoQ5gXd74VaK0=";
   };
