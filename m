From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] schemaspy: 6.1.0-SNAPSHOT -> 6.2.4
Date: Sat, 24 Aug 2024 14:25:01 +0000
Message-ID: <337020.patch.eed465da4251@nixpkgs.nixlore.dev>
In-Reply-To: <337020@nixpkgs.nixlore.dev>
References: <337020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337020/commits/eed465da4251973c72cd0bb2aa9fddfec86704c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/schemaspy/schemaspy/releases/tag/v6.2.4
https://github.com/schemaspy/schemaspy/compare/v6.1.0...v6.2.4
---
 .../tools/database/schemaspy/default.nix      | 43 +++++--------------
 1 file changed, 11 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
index e8937c67b186..35bf84f28613 100644
--- a/pkgs/development/tools/database/schemaspy/default.nix
+++ b/pkgs/development/tools/database/schemaspy/default.nix
@@ -2,59 +2,39 @@
 , maven
 , jre
 , makeWrapper
-, git
 , fetchFromGitHub
 , graphviz
-, ensureNewerSourcesHook
 , nix-update-script
 }:
 
 maven.buildMavenPackage rec {
   pname = "schemaspy";
-  version = "6.1.1-SNAPSHOT";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "schemaspy";
     repo = "schemaspy";
-    rev = "110b1614f9ae4aec0e4dc4e8f0e7c647274d3af6";
-    hash = "sha256-X5B34zGhD/NxcK8TQvwdk1NljGJ1HwfBp47ocbE4HiU=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yEqhLpGrJ4hki8o+u+bigVXv+3YvEb8TvHDTYsEl8z4=";
   };
 
-  mvnParameters = "-Dmaven.test.skip=true";
-  mvnFetchExtraArgs = {
-    nativeBuildInputs = [
-      # the build system gets angry if it doesn't see git (even though it's not
-      # actually in a git repository)
-      git
-      maven
-    ];
-  };
-  mvnHash = "sha256-1x6cNt6t3FnjRNg8iNYflkyDnuPFXGKoxhVJWoz2jIU=";
+  mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
+  mvnHash = "sha256-LCPRiY/DDSUnLGnaFUS9PPKnh3TmSyAOqKfEKRLRjpg=";
 
   nativeBuildInputs = [
     makeWrapper
-    git
-
-    # springframework boot gets angry about 1970 sources
-    # fix from https://github.com/nix-community/mavenix/issues/25
-    (ensureNewerSourcesHook { year = "1980"; })
   ];
 
-  wrappedPath = lib.makeBinPath [
-    graphviz
-  ];
-
-  preBuild = ''
-    VERSION=${version}
-    SEMVER_STR=${version}
-  '';
-
   installPhase = ''
-    install -D target/${pname}-${version}.jar $out/share/java/${pname}-${version}.jar
+    runHook preInstall
+
+    install -D target/${pname}-${version}-app.jar $out/share/java/${pname}-${version}.jar
 
     makeWrapper ${jre}/bin/java $out/bin/schemaspy \
       --add-flags "-jar $out/share/java/${pname}-${version}.jar" \
-      --prefix PATH : "$wrappedPath"
+      --prefix PATH : ${lib.makeBinPath [ graphviz ]}
+
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -67,4 +47,3 @@ maven.buildMavenPackage rec {
     maintainers = with maintainers; [ jraygauthier ];
   };
 }
-
