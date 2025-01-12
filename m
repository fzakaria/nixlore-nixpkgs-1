From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:16 +0000
Message-ID: <373307.patch.6805f17a849b@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/6805f17a849b8da25f825607d2835489c38fb1c2
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 0d148f99e6f7..9e41a37fa3f7 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -8,8 +8,10 @@ mkCoqDerivation {
   pname = "matrix";
   owner = "zhengpushi";
   repo = "CoqMatrix";
-  inherit version;
-  defaultVersion = "1.0.6";
+  inherit version;  
+  defaultVersion =  with versions; switch [ coq.version mathcomp.version ] [
+      { cases = [ (range "8.7" "8.18")  "1.11.0" ];             out = "1.0.6"; }
+    ] null;
   release = {
     "1.0.6".sha256 = "sha256-XsM3fSstvB6GE5OqT7CFro+RWiYEgJsoQ5gXd74VaK0=";
   };
