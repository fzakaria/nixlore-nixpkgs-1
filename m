From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/67] Avoid top-level `with ...;` in pkgs/development/tools/clpm/default.nix
Date: Tue, 19 Mar 2024 23:08:00 +0000
Message-ID: <297289.patch.a1215f89803e@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/a1215f89803e95088858ff6ccb4183aefb2dcae4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clpm/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 1a6262913aa4..7f11a70a12af 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -9,12 +9,11 @@
 # Broken on newer versions:
 # "https://gitlab.common-lisp.net/clpm/clpm/-/issues/51". Once that bug is
 # fixed, remove this, and all 2.1.9 references from the SBCL build file.
-with rec {
+let
   sbcl_2_1_9 = sbcl.override (_: {
     version = "2.1.9";
   });
-};
-
+in
 
 stdenv.mkDerivation rec {
   pname = "clpm";
