From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: fix place of rPackages.arrow comment
Date: Mon, 03 Mar 2025 18:52:26 +0000
Message-ID: <386803.patch.b99e8d923b64@nixpkgs.nixlore.dev>
In-Reply-To: <386803@nixpkgs.nixlore.dev>
References: <386803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386803/commits/b99e8d923b6467051f4489c0b3d732ec206188b1
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 890112c4d635..4c05436a9f14 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1025,16 +1025,6 @@ let
   ];
 
   otherOverrides = old: new: {
-    # it can happen that the major version of arrow-cpp is ahead of the
-    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
-    # build failures and manual updates of the hash, we use the R source at
-    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
-    # not exactly represent the CRAN sources, but because patching of the
-    # CRAN R package is mostly done to meet special CRAN build requirements,
-    # this is a straightforward approach. Example where patching was necessary
-    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
-    #   https://github.com/apache/arrow/issues/39698 )
-
     ACME = old.ACME.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # Avoid incompatible pointer type error
@@ -1046,6 +1036,15 @@ let
       RGL_USE_NULL = "true";
     });
 
+    # it can happen that the major version of arrow-cpp is ahead of the
+    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
+    # build failures and manual updates of the hash, we use the R source at
+    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
+    # not exactly represent the CRAN sources, but because patching of the
+    # CRAN R package is mostly done to meet special CRAN build requirements,
+    # this is a straightforward approach. Example where patching was necessary
+    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
+    #   https://github.com/apache/arrow/issues/39698 )
     arrow = old.arrow.overrideAttrs (attrs: {
       src = pkgs.arrow-cpp.src;
       name = "r-arrow-${pkgs.arrow-cpp.version}";
