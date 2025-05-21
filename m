From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fix formatting
Date: Wed, 21 May 2025 12:17:02 +0000
Message-ID: <409394.patch.efafd2dbc70c@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394/commits/efafd2dbc70c5ede9421718166c0dc583c47b2a0
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/sonar-scanner-cli-minimal/package.nix  | 97 -------------------
 pkgs/top-level/all-packages.nix               | 23 +++++
 2 files changed, 23 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix

diff --git a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
deleted file mode 100644
index 3b965cd6dd09..000000000000
--- a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  coreutils,
-  fetchFromGitHub,
-  jre_minimal,
-  jdk21_headless,
-  libarchive,
-  makeWrapper,
-  maven,
-  nix-update-script,
-}:
-
-let
-  jre = jre_minimal.override {
-    jdk = jdk21_headless;
-    modules = [
-      "java.base"
-      "java.logging"
-      "java.naming"
-      "java.sql"
-      "java.xml"
-      "jdk.crypto.ec"
-      "jdk.jdwp.agent"
-      "jdk.unsupported"
-    ];
-  };
-in
-maven.buildMavenPackage rec {
-  pname = "sonar-scanner-cli";
-  version = "7.1.0.4889";
-
-  src = fetchFromGitHub {
-    owner = "SonarSource";
-    repo = "sonar-scanner-cli";
-    tag = version;
-    hash = "sha256-6TUwk9TyXzGHIEKkzELH+EQppCPLCg192a4ed1ycFrk=";
-  };
-
-  mvnHash = "sha256-uPdnXT/QuhGJ+9Y7TouR+nNm3SUyTxgecuDcMZV/Iq8=";
-
-  mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
-
-  nativeBuildInputs = [
-    # For bsdtar (name is a misnomer since it handles multiple archive formats) to extract nested directories from .zip files.
-    libarchive
-    makeWrapper
-  ];
-
-  doCheck = false;
-
-  # The .zip file with the programs is placed at "target/sonar-scanner-{project.version}.zip".
-  #
-  # To compute this .zip file path directly, we need to get the project version from the project's pom.xml.
-  #
-  # Parsing pom.xml is unsafe because project versions can be set dynamically. We need to use maven-help-plugin to get the evaluated value instead.
-  #
-  # Network isolation, however, prevents Maven from downloading packages in our shell script so we can't do this:
-  #
-  #   MAVEN_PROJECT_VERSION=$(mvn org.apache.maven.plugins:maven-help-plugin:3.4.1:evaluate \
-  #     -Dmaven.repo.local=.m2 \
-  #     -Dexpression=project.version \
-  #     -DforceStdout \
-  #     --quiet)
-  #
-  # We'll use wildcard expansion instead to find (what should be) the only .zip file in the "target" directory.
-  installPhase = ''
-    mkdir $out
-
-    FILES=(target/sonar-scanner-*.zip)
-    bsdtar --extract --file ''${FILES[0]} --strip-components 1 --directory $out
-
-    wrapProgram $out/bin/sonar-scanner \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          jre
-        ]
-      } \
-      --set JAVA_HOME ${jre}
-
-    wrapProgram $out/bin/sonar-scanner-debug \
-      --prefix PATH : ${lib.makeBinPath [ coreutils ]}
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Scanner CLI for SonarQube and SonarCloud";
-    homepage = "https://github.com/SonarSource/sonar-scanner-cli";
-    license = lib.licenses.lgpl3Only;
-    mainProgram = "sonar-scanner";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ peterromfeldhk ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8ed42c1930a..27c4b3fb079e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1164,6 +1164,29 @@ with pkgs;
     jdk = jdk8;
   };
 
+  sonar-scanner-cli-minimal =
+    (sonar-scanner-cli.override {
+      jre = jre_minimal.override {
+        jdk = jdk21_headless;
+        modules = [
+          "java.base"
+          "java.logging"
+          "java.naming"
+          "java.sql"
+          "java.xml"
+          "jdk.crypto.ec"
+          "jdk.jdwp.agent"
+          "jdk.unsupported"
+        ];
+      };
+    }).overrideAttrs
+      (oldAttrs: {
+        name = "${oldAttrs.pname}-minimal-${oldAttrs.version}";
+        meta = oldAttrs.meta // {
+          description = "${oldAttrs.meta.description} (minimal JRE)";
+        };
+      });
+
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
