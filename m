From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixVersions.nix_2_26: Use default boost package
Date: Wed, 22 Jan 2025 14:59:06 +0000
Message-ID: <375856.patch.3cbcec03f22d@nixpkgs.nixlore.dev>
In-Reply-To: <375856@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856/commits/3cbcec03f22d70bc6df9b5c99e380a08a3968133
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/2_26/dependencies.nix  | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
index e226384f2acf..fddcf228e7cb 100644
--- a/pkgs/tools/package-management/nix/2_26/dependencies.nix
+++ b/pkgs/tools/package-management/nix/2_26/dependencies.nix
@@ -159,21 +159,6 @@ scope: {
     enableLargeConfig = true;
   };
 
-  # TODO Hack until https://github.com/NixOS/nixpkgs/issues/45462 is fixed.
-  boost =
-    (pkgs.boost.override {
-      extraB2Args = [
-        "--with-container"
-        "--with-context"
-        "--with-coroutine"
-      ];
-    }).overrideAttrs
-      (old: {
-        # Need to remove `--with-*` to use `--with-libraries=...`
-        buildPhase = lib.replaceStrings [ "--without-python" ] [ "" ] old.buildPhase;
-        installPhase = lib.replaceStrings [ "--without-python" ] [ "" ] old.installPhase;
-      });
-
   libgit2 = libgit2-thin-packfile;
 
   inherit resolvePath filesetToSource;
