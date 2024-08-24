From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] schemaspy: reformat and migrate to pkgs/by-name
Date: Sat, 24 Aug 2024 14:25:03 +0000
Message-ID: <337020.patch.79eeb500d692@nixpkgs.nixlore.dev>
In-Reply-To: <337020@nixpkgs.nixlore.dev>
References: <337020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337020/commits/79eeb500d69231144d5ac3a65ce2c808e74cae0a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemaspy/package.nix         | 53 +++++++++++++++++++
 .../tools/database/schemaspy/default.nix      | 49 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/sc/schemaspy/package.nix
 delete mode 100644 pkgs/development/tools/database/schemaspy/default.nix

diff --git a/pkgs/by-name/sc/schemaspy/package.nix b/pkgs/by-name/sc/schemaspy/package.nix
new file mode 100644
index 000000000000..4c5ac81c879a
--- /dev/null
+++ b/pkgs/by-name/sc/schemaspy/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  graphviz,
+  jre,
+  makeWrapper,
+  maven,
+  nix-update-script,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "schemaspy";
+  version = "6.2.4";
+
+  src = fetchFromGitHub {
+    owner = "schemaspy";
+    repo = "schemaspy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yEqhLpGrJ4hki8o+u+bigVXv+3YvEb8TvHDTYsEl8z4=";
+  };
+
+  mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
+  mvnHash = "sha256-LCPRiY/DDSUnLGnaFUS9PPKnh3TmSyAOqKfEKRLRjpg=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D target/${pname}-${version}-app.jar $out/share/java/${pname}-${version}.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/schemaspy \
+      --add-flags "-jar $out/share/java/${pname}-${version}.jar" \
+      --prefix PATH : ${lib.makeBinPath [ graphviz ]}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://schemaspy.org";
+    description = "Document your database simply and easily";
+    mainProgram = "schemaspy";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      jraygauthier
+      anthonyroussel
+    ];
+  };
+}
diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
deleted file mode 100644
index 4ec90ebe8e46..000000000000
--- a/pkgs/development/tools/database/schemaspy/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, maven
-, jre
-, makeWrapper
-, fetchFromGitHub
-, graphviz
-, nix-update-script
-}:
-
-maven.buildMavenPackage rec {
-  pname = "schemaspy";
-  version = "6.2.4";
-
-  src = fetchFromGitHub {
-    owner = "schemaspy";
-    repo = "schemaspy";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-yEqhLpGrJ4hki8o+u+bigVXv+3YvEb8TvHDTYsEl8z4=";
-  };
-
-  mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
-  mvnHash = "sha256-LCPRiY/DDSUnLGnaFUS9PPKnh3TmSyAOqKfEKRLRjpg=";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D target/${pname}-${version}-app.jar $out/share/java/${pname}-${version}.jar
-
-    makeWrapper ${jre}/bin/java $out/bin/schemaspy \
-      --add-flags "-jar $out/share/java/${pname}-${version}.jar" \
-      --prefix PATH : ${lib.makeBinPath [ graphviz ]}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    homepage = "https://schemaspy.org";
-    description = "Document your database simply and easily";
-    mainProgram = "schemaspy";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ jraygauthier anthonyroussel ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004007fb0b72..9ede9d2fe2a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18899,8 +18899,6 @@ with pkgs;
 
   shellharden = callPackage ../development/tools/shellharden { };
 
-  schemaspy = callPackage ../development/tools/database/schemaspy { };
-
   scenebuilder = callPackage ../development/tools/scenebuilder { };
 
   scenic-view = callPackage ../development/tools/scenic-view { };
