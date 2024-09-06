From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] forgejo: Rename srcOverride to source and add add comments
Date: Fri, 06 Sep 2024 11:28:24 +0000
Message-ID: <340059.patch.56fc3d749cb4@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059/commits/56fc3d749cb4748e96790ea93630f5e55824d960
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index bd8dfea65041..e0c5edb47eee 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -1,12 +1,12 @@
 {
   lts ? false,
-  version,
-  rev ? null,
-  srcOverride ? null,
-  hash,
+  version, # used as revision if 'rev' is not given
+  rev ? null, # specify this to use a different revision than the version directly. Included later in version string.
+  source ? null, # to override the entire forgejo source. Don't use overrideAttrs for this!
+  hash ? "", # specify if you don't specify source
   npmDepsHash,
   vendorHash,
-  extraRuntimeInputs ? [ ],
+  extraRuntimeInputs ? [ ], # list of packages the forgejo executable should have access to
   nixUpdateExtraArgs ? [ ],
 }:
 
@@ -33,8 +33,8 @@
 let
   versionString = if builtins.isString rev then "${version}-${rev}" else version;
   src =
-    if !builtins.isNull srcOverride then
-      srcOverride
+    if !builtins.isNull source then
+      source
     else
       fetchFromGitea {
         domain = "codeberg.org";
