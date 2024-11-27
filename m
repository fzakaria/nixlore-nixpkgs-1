From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 27 Nov 2024 22:38:46 +0000
Message-ID: <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
In-Reply-To: <359693@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693/commits/25f974d9929c11d88fff6a21ebaff6182ebeafcb
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cratedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
index 299cb150adf3..35a928ba283b 100644
--- a/pkgs/by-name/cr/cratedb/package.nix
+++ b/pkgs/by-name/cr/cratedb/package.nix
@@ -11,7 +11,7 @@
 let
   # Wants at least Java 22
   jdk = openjdk23;
-  version = "5.9.3";
+  version = "5.9.5";
 in
 maven.buildMavenPackage {
   pname = "cratedb";
@@ -21,7 +21,7 @@ maven.buildMavenPackage {
     owner = "crate";
     repo = "crate";
     tag = version;
-    hash = "sha256-k+b11pU6ct1s6FEKW3j8kNl+3hYTb+SutcjBI6VKI5s=";
+    hash = "sha256-T72Cy/jU8l68Res85bcZysRB81IqUF4eqgRxW7TJ+6Q=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +33,7 @@ maven.buildMavenPackage {
     (replaceVars ./fix-poms.patch { inherit jdk; })
   ];
 
-  mvnHash = "sha256-u24+hYGY+zE93IhMTqj+Bdzuks6yFFA1uSk/Ya5mxLc=";
+  mvnHash = "sha256-D5cVCx++99DJWX5UHgJydDDYCYmH1cKQ3EAKktFz+gE=";
   mvnJdk = jdk;
 
   installPhase = ''
