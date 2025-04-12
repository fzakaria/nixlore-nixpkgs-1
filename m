From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 12:38:49 +0000
Message-ID: <398131.patch.3623d5e62ef7@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131/commits/3623d5e62ef73df26a6f7028a7a762fe3ef9e44c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index a45d2446f124..273cabd50f3a 100644
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -9,7 +9,6 @@
   package ? null,
   maintainer ? null,
   predicate ? null,
-  get-script ? pkg: pkg.updateScript or null,
   path ? null,
   max-workers ? null,
   include-overlays ? false,
@@ -36,6 +35,8 @@ let
 
   inherit (pkgs) lib;
 
+  get-script = pkg: pkg.updateScript or (pkgs.nix-update-script { });
+
   # Remove duplicate elements from the list based on some extracted value. O(n^2) complexity.
   nubOn =
     f: list:
@@ -110,11 +111,11 @@ let
   # Recursively find all packages (derivations) in `pkgs` matching `cond` predicate.
   packagesWith = packagesWithPath [ ];
 
-  # Recursively find all packages in `pkgs` with updateScript matching given predicate.
+  # Recursively find all packages in `pkgs` matching given predicate.
   packagesWithUpdateScriptMatchingPredicate =
     cond: packagesWith (path: pkg: (get-script pkg != null) && cond path pkg);
 
-  # Recursively find all packages in `pkgs` with updateScript by given maintainer.
+  # Recursively find all packages in `pkgs` by given maintainer.
   packagesWithUpdateScriptAndMaintainer =
     maintainer':
     let
@@ -185,8 +186,7 @@ let
 
         % nix-shell maintainers/scripts/update.nix --argstr maintainer garbas
 
-    to run all update scripts for all packages that lists \`garbas\` as a maintainer
-    and have \`updateScript\` defined, or:
+    to run all update scripts for all packages that lists \`garbas\` as a maintainer, or:
 
         % nix-shell maintainers/scripts/update.nix --argstr package nautilus
 
