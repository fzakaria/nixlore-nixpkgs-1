From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.spacy: remove debug code
Date: Sun, 17 Nov 2024 13:05:12 +0000
Message-ID: <356705.patch.c019ccc81c3c@nixpkgs.nixlore.dev>
In-Reply-To: <356705@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705/commits/c019ccc81c3c9a601f2122987de938477fd69845
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/models.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
index 9a78392fb5eb..b1d5ec36a10c 100644
--- a/pkgs/development/python-modules/spacy/models.nix
+++ b/pkgs/development/python-modules/spacy/models.nix
@@ -69,9 +69,8 @@ let
           # Uses numpy 2.x, while the rest of the dependencies still uses
           # numpy 1.x. Remove once all spaCy packages are updated for
           # numpy 2.x.
-          cat meta.json
           substituteInPlace meta.json \
-          --replace-fail "spacy-pkuseg>=1.0.0,<2.0.0" "spacy-pkuseg"
+            --replace-fail "spacy-pkuseg>=1.0.0,<2.0.0" "spacy-pkuseg"
         '';
 
       nativeBuildInputs = [ setuptools ] ++ lib.optionals requires-protobuf [ protobuf ];
