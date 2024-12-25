From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lemminx: refactor to online build
Date: Wed, 25 Dec 2024 16:37:47 +0000
Message-ID: <368156.patch.341c3b79b5a9@nixpkgs.nixlore.dev>
In-Reply-To: <368156@nixpkgs.nixlore.dev>
References: <368156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368156/commits/341c3b79b5a9fa23707de37c70a7c0738afd641e
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index f8f73a67b8ed..bece2db106a3 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -42,21 +42,11 @@ maven.buildMavenPackage rec {
     '';
   };
 
-  manualMvnArtifacts = [
-    "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
-    "org.junit.platform:junit-platform-launcher:1.10.0"
-  ];
-
   mvnJdk = jdk_headless;
-  mvnHash = "sha256-jIvYUATcNUZZmZcXbUMqyHGX4CYiXqL0jkji+zrCYJY=";
-
-  buildOffline = true;
-
-  # disable gitcommitid plugin which needs a .git folder which we
-  # don't have
-  mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
+  mvnHash = "sha256-Bl+fASYrSIzpmI0FQ3N7CUJb3a04wq3Vzc27JbD8qk8=";
 
-  # disable failing tests which either need internet access or are flaky
+  # Disable gitcommitid plugin which needs a .git folder which we don't have.
+  # Disable failing tests which either need internet access or are flaky.
   mvnParameters = lib.escapeShellArgs [
     "-Dmaven.gitcommitid.skip=true"
     "-Dtest=!XMLValidationCommandTest,
@@ -70,15 +60,16 @@ maven.buildMavenPackage rec {
     !MissingChildElementCodeActionTest,
     !XSDValidationExternalResourcesTest,
     !DocumentLifecycleParticipantTest,
-    !DTDValidationExternalResourcesTest"
+    !DTDValidationExternalResourcesTest,
+    !DTDHoverExtensionsTest,
+    !CacheResourcesManagerTest"
   ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin $out/share
-    install -Dm644 org.eclipse.lemminx/target/org.eclipse.lemminx-uber.jar \
-      $out/share
+    install -Dm644 org.eclipse.lemminx/target/org.eclipse.lemminx-uber.jar $out/share
 
     makeWrapper ${jre}/bin/java $out/bin/lemminx \
       --add-flags "-jar $out/share/org.eclipse.lemminx-uber.jar"
