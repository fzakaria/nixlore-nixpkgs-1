From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keycloak: build from source
Date: Sun, 21 Jul 2024 19:54:56 +0000
Message-ID: <328977.patch.d6532593a007@nixpkgs.nixlore.dev>
In-Reply-To: <328977@nixpkgs.nixlore.dev>
References: <328977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328977/commits/d6532593a0072fbd572970d7ebe59f3ae593bd3d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/disable-pnpm-install.patch    | 216 ++++++++++++++++++
 pkgs/by-name/ke/keycloak/package.nix          |  72 +++++-
 2 files changed, 277 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ke/keycloak/disable-pnpm-install.patch

diff --git a/pkgs/by-name/ke/keycloak/disable-pnpm-install.patch b/pkgs/by-name/ke/keycloak/disable-pnpm-install.patch
new file mode 100644
index 000000000000..32670308852e
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/disable-pnpm-install.patch
@@ -0,0 +1,216 @@
+diff --git a/distribution/galleon-feature-packs/saml-adapter-galleon-pack/pom.xml b/distribution/galleon-feature-packs/saml-adapter-galleon-pack/pom.xml
+index 422120a3ec..d6f1269d6f 100644
+--- a/distribution/galleon-feature-packs/saml-adapter-galleon-pack/pom.xml
++++ b/distribution/galleon-feature-packs/saml-adapter-galleon-pack/pom.xml
+@@ -233,20 +233,6 @@
+                         <version>${wildfly.common.wildfly.aligned.version}</version>
+                     </dependency>
+                 </dependencies>
+-                <executions>
+-                    <execution>
+-                        <id>keycloak-saml-adapter-galleon-pack-build</id>
+-                        <goals>
+-                            <goal>build-feature-pack</goal>
+-                        </goals>
+-                        <phase>compile</phase>
+-                        <configuration>
+-                            <generate-channel-manifest>true</generate-channel-manifest>
+-                            <add-feature-packs-as-required-manifests>false</add-feature-packs-as-required-manifests>
+-                            <fork-embedded>false</fork-embedded>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+             </plugin>
+             <plugin>
+                 <groupId>org.wildfly.maven.plugins</groupId>
+@@ -296,4 +282,4 @@
+             </build>
+         </profile>
+     </profiles>
+-</project>
+\ No newline at end of file
++</project>
+diff --git a/js/apps/account-ui/pom.xml b/js/apps/account-ui/pom.xml
+index bfd3897087..1e92b431c2 100644
+--- a/js/apps/account-ui/pom.xml
++++ b/js/apps/account-ui/pom.xml
+@@ -65,35 +65,5 @@
+             </resource>
+         </resources>
+ 
+-        <plugins>
+-            <plugin>
+-                <groupId>com.github.eirslett</groupId>
+-                <artifactId>frontend-maven-plugin</artifactId>
+-                <executions>
+-                    <execution>
+-                        <id>lib-build</id>
+-                        <goals>
+-                            <goal>pnpm</goal>
+-                        </goals>
+-                        <configuration>
+-                            <arguments>build</arguments>
+-                            <environmentVariables>
+-                                <LIB>true</LIB>
+-                            </environmentVariables>
+-                        </configuration>
+-                    </execution>
+-                    <execution>
+-                        <id>pack</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>pnpm</goal>
+-                        </goals>
+-                        <configuration>
+-                            <arguments>pack --pack-destination=target</arguments>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+-        </plugins>
+     </build>
+-</project>
+\ No newline at end of file
++</project>
+diff --git a/js/libs/keycloak-admin-client/pom.xml b/js/libs/keycloak-admin-client/pom.xml
+index febefd67f3..655cbea8f2 100644
+--- a/js/libs/keycloak-admin-client/pom.xml
++++ b/js/libs/keycloak-admin-client/pom.xml
+@@ -42,22 +42,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <groupId>com.github.eirslett</groupId>
+-                <artifactId>frontend-maven-plugin</artifactId>
+-                <executions>
+-                    <execution>
+-                        <id>pack</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>pnpm</goal>
+-                        </goals>
+-                        <configuration>
+-                            <arguments>pack --pack-destination=target</arguments>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+         </plugins>
+     </build>
+ </project>
+diff --git a/js/libs/keycloak-js/pom.xml b/js/libs/keycloak-js/pom.xml
+index 6eef60e08c..c63b83f2f6 100644
+--- a/js/libs/keycloak-js/pom.xml
++++ b/js/libs/keycloak-js/pom.xml
+@@ -42,22 +42,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <groupId>com.github.eirslett</groupId>
+-                <artifactId>frontend-maven-plugin</artifactId>
+-                <executions>
+-                    <execution>
+-                        <id>pack</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>pnpm</goal>
+-                        </goals>
+-                        <configuration>
+-                            <arguments>pack --pack-destination=target</arguments>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+             <plugin>
+                 <groupId>org.codehaus.mojo</groupId>
+                 <artifactId>build-helper-maven-plugin</artifactId>
+diff --git a/js/libs/ui-shared/pom.xml b/js/libs/ui-shared/pom.xml
+index b926509100..7fd282c0e0 100644
+--- a/js/libs/ui-shared/pom.xml
++++ b/js/libs/ui-shared/pom.xml
+@@ -42,22 +42,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <groupId>com.github.eirslett</groupId>
+-                <artifactId>frontend-maven-plugin</artifactId>
+-                <executions>
+-                    <execution>
+-                        <id>pack</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>pnpm</goal>
+-                        </goals>
+-                        <configuration>
+-                            <arguments>pack --pack-destination=target</arguments>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+         </plugins>
+     </build>
+ </project>
+diff --git a/pom.xml b/pom.xml
+index 14785bd060..3603c58657 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -230,12 +230,6 @@
+         <!-- Version suffix that is appended to directories. Default is the maven GAV version but this can be edited to use a short form version -->
+         <server.output.dir.version>${project.version}</server.output.dir.version>
+ 
+-        <!-- Frontend -->
+-        <node.version>v20.13.0</node.version>
+-        <pnpm.version>9.1.0</pnpm.version>
+-        <pnpm.args.install>install --prefer-offline --frozen-lockfile --ignore-scripts</pnpm.args.install>
+-        <!-- The clean step is skipped on Windows -->
+-        <js.skip.clean>false</js.skip.clean>
+     </properties>
+ 
+     <url>http://keycloak.org</url>
+@@ -1660,43 +1654,6 @@
+                         </filesets>
+                     </configuration>
+                 </plugin>
+-                <plugin>
+-                    <groupId>com.github.eirslett</groupId>
+-                    <artifactId>frontend-maven-plugin</artifactId>
+-                    <version>${frontend.plugin.version}</version>
+-                    <executions>
+-                        <execution>
+-                            <goals>
+-                                <goal>install-node-and-pnpm</goal>
+-                            </goals>
+-                        </execution>
+-                        <execution>
+-                            <id>pnpm-install</id>
+-                            <goals>
+-                                <goal>pnpm</goal>
+-                            </goals>
+-                            <configuration>
+-                                <arguments>install --prefer-offline --frozen-lockfile --ignore-scripts</arguments>
+-                                <workingDirectory>${maven.multiModuleProjectDirectory}</workingDirectory>
+-                            </configuration>
+-                        </execution>
+-                        <execution>
+-                            <id>pnpm-build</id>
+-                            <goals>
+-                                <goal>pnpm</goal>
+-                            </goals>
+-                            <configuration>
+-                                <arguments>build</arguments>
+-                            </configuration>
+-                        </execution>
+-                    </executions>
+-                    <configuration>
+-                        <nodeVersion>${node.version}</nodeVersion>
+-                        <pnpmVersion>${pnpm.version}</pnpmVersion>
+-                        <installDirectory>${maven.multiModuleProjectDirectory}</installDirectory>
+-                        <pnpmInheritsProxyConfigFromMaven>false</pnpmInheritsProxyConfigFromMaven>
+-                    </configuration>
+-                </plugin>
+                 <plugin>
+                     <groupId>org.keycloak</groupId>
+                     <artifactId>keycloak-distribution-licenses-maven-plugin</artifactId>
diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index b8802f0eba64..29086836076e 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -1,41 +1,92 @@
 {
   stdenv,
   lib,
-  fetchzip,
+  fetchFromGitHub,
+  maven,
+  pnpm_9,
   makeWrapper,
   jre,
+  nodejs,
   nixosTests,
   callPackage,
   confFile ? null,
   plugins ? [ ],
   extraFeatures ? [ ],
   disabledFeatures ? [ ],
+  stdenvNoCC,
 }:
 
 let
+  pnpm = pnpm_9;
   featuresSubcommand = ''
     ${lib.optionalString (extraFeatures != [ ]) "--features=${lib.concatStringsSep "," extraFeatures}"} \
     ${lib.optionalString (disabledFeatures != [ ]) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
   '';
-in stdenv.mkDerivation rec {
+
   pname = "keycloak";
   version = "25.0.2";
 
-  src = fetchzip {
-    url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-DYuK1W8dXI/UUB+9HzMnjiJdpJulS3QuIpmr3AA4OLo=";
+  src = fetchFromGitHub {
+    owner = "keycloak";
+    repo = "keycloak";
+    rev = "refs/tags/${version}";
+    hash = "sha256-7YJjOChUC5HScNdU5XXp3gDparRCKtj1s2FQwyp6RPI=";
   };
 
+  frontend = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "keycloak-frontend";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm.configHook
+    ];
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname version src;
+      hash = "sha256-r1ZY3pK1ljWZ/N87a4fvn6mDfkRJWs+IF/G2wu3Ojzc=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -r . $out/
+
+      runHook postInstall
+    '';
+
+  });
+in
+maven.buildMavenPackage rec {
+  inherit pname version src;
+
+  patches = [ ./disable-pnpm-install.patch ];
+
+  mvnHash = "sha256-mJvZ7OQVf9/dgIjb+k5Kg+2O0SGQ8XJwjM7UtcTrQXY=";
+
+  mvnParameters = lib.escapeShellArgs [
+    "-Pdistribution"
+    "-DskipTestsuite"
+    "-DskipTests"
+  ];
+
   nativeBuildInputs = [
     jre
     makeWrapper
   ];
 
-  patches = [
-    # Make home.dir and config.dir configurable through the
-    # KC_HOME_DIR and KC_CONF_DIR environment variables.
-    ./config_vars.patch
-  ];
+  configurePhase = ''
+    runHook preConfigure
+    ln -s "${frontend}" node_modules
+    runHook postConfigure
+  '';
+
+  #patches = [
+  #  # Make home.dir and config.dir configurable through the
+  #  # KC_HOME_DIR and KC_CONF_DIR environment variables.
+  #  ./config_vars.patch
+  #];
 
   buildPhase = ''
     runHook preBuild
@@ -85,7 +136,6 @@ in stdenv.mkDerivation rec {
   meta = {
     homepage = "https://www.keycloak.org";
     description = "Identity and access management for modern applications and services";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
     platforms = jre.meta.platforms;
     maintainers = with lib.maintainers; [ ngerstle talyz nickcao ];
