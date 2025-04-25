From: "Dominik Schwaiger" <mail@dominik-schwaiger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muon-ssh: init at 3.0.0
Date: Fri, 25 Apr 2025 21:02:38 +0000
Message-ID: <401886.patch.8b908971f13c@nixpkgs.nixlore.dev>
In-Reply-To: <401886@nixpkgs.nixlore.dev>
References: <401886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401886/commits/8b908971f13c3b0479c05a4a639e11359f82474a
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon-ssh/jediterm.patch    |  28 ++++
 pkgs/by-name/mu/muon-ssh/no-builders.patch | 145 +++++++++++++++++++++
 pkgs/by-name/mu/muon-ssh/package.nix       |  87 +++++++++++++
 3 files changed, 260 insertions(+)
 create mode 100644 pkgs/by-name/mu/muon-ssh/jediterm.patch
 create mode 100644 pkgs/by-name/mu/muon-ssh/no-builders.patch
 create mode 100644 pkgs/by-name/mu/muon-ssh/package.nix

diff --git a/pkgs/by-name/mu/muon-ssh/jediterm.patch b/pkgs/by-name/mu/muon-ssh/jediterm.patch
new file mode 100644
index 000000000000..3cddc870779f
--- /dev/null
+++ b/pkgs/by-name/mu/muon-ssh/jediterm.patch
@@ -0,0 +1,28 @@
+diff --git a/muon-app/pom.xml b/muon-app/pom.xml
+index 29847d3..595447a 100644
+--- a/muon-app/pom.xml
++++ b/muon-app/pom.xml
+@@ -24,12 +24,12 @@
+         <dependency>
+             <groupId>org.jetbrains.jediterm</groupId>
+             <artifactId>jediterm-core</artifactId>
+-            <version>3.51-SNAPSHOT</version>
++            <version>3.51</version>
+         </dependency>
+         <dependency>
+             <groupId>org.jetbrains.jediterm</groupId>
+             <artifactId>jediterm-ui</artifactId>
+-            <version>3.51-SNAPSHOT</version>
++            <version>3.51</version>
+         </dependency>
+ 
+         <dependency>
+@@ -374,7 +374,7 @@
+         <repository>
+             <id>personal</id>
+             <name>extra</name>
+-            <url>https://subhra74.github.io/extra-jars/</url>
++            <url>https://packages.jetbrains.team/maven/p/ij/intellij-dependencies</url>
+         </repository>
+     </repositories>
+ </project>
\ No newline at end of file
diff --git a/pkgs/by-name/mu/muon-ssh/no-builders.patch b/pkgs/by-name/mu/muon-ssh/no-builders.patch
new file mode 100644
index 000000000000..106982e6d9ff
--- /dev/null
+++ b/pkgs/by-name/mu/muon-ssh/no-builders.patch
@@ -0,0 +1,145 @@
+diff --git a/muon-app/pom.xml b/muon-app/pom.xml
+index 05eb5e1..fd77451 100644
+--- a/muon-app/pom.xml
++++ b/muon-app/pom.xml
+@@ -199,140 +199,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <artifactId>jdeb</artifactId>
+-                <groupId>org.vafer</groupId>
+-                <version>1.7</version>
+-                <executions>
+-                    <execution>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>jdeb</goal>
+-                        </goals>
+-                        <configuration>
+-                            <controlDir>${basedir}/deb/control</controlDir>
+-                            <deb>${project.build.directory}/muonssh_${project.version}.deb</deb>
+-                            <dataSet>
+-                                <data>
+-                                    <src>${basedir}/deb/opt/muonssh/muonssh-logo.png</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/opt/muonssh</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${basedir}/deb/usr/share/applications/muonssh.desktop</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/usr/share/applications</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${basedir}/deb/usr/bin/muonssh</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/usr/bin</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>755</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${project.build.directory}/${project.build.finalName}.jar</src>
+-                                    <type>file</type>
+-                                    <dst>muonssh.jar</dst>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/opt/muonssh</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                            </dataSet>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+-            <plugin>
+-                <groupId>com.akathist.maven.plugins.launch4j</groupId>
+-                <artifactId>launch4j-maven-plugin</artifactId>
+-                <version>2.1.2</version>
+-                <executions>
+-                    <execution>
+-                        <id>l4j-clui</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>launch4j</goal>
+-                        </goals>
+-                        <configuration>
+-                            <icon>${basedir}/exe/muonssh.ico</icon>
+-                            <headerType>gui</headerType>
+-                            <outfile>target/muonssh_${project.version}.exe</outfile>
+-                            <jar>target/muonssh_${project.version}.jar</jar>
+-                            <errTitle>Failed to load muonssh</errTitle>
+-                            <downloadUrl>https://www.oracle.com/java/technologies/downloads/#java11-windows
+-                            </downloadUrl>
+-                            <classPath>
+-                                <mainClass>muon.app.App</mainClass>
+-                                <addDependencies>false</addDependencies>
+-                                <preCp>anything</preCp>
+-                            </classPath>
+-                            <jre>
+-                                <minVersion>11.0.0</minVersion>
+-                            </jre>
+-                            <versionInfo>
+-                                <fileVersion>1.0.0.0</fileVersion>
+-                                <txtFileVersion>1.0.0.0</txtFileVersion>
+-                                <fileDescription>Executes muon ssh client</fileDescription>
+-                                <copyright>GPLv3.0</copyright>
+-                                <productVersion>${project.version}.0</productVersion>
+-                                <txtProductVersion>${project.version}.0</txtProductVersion>
+-                                <productName>MuonSSH</productName>
+-                                <internalName>muonssh</internalName>
+-                                <originalFilename>muonssh.exe</originalFilename>
+-                            </versionInfo>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+-            <plugin>
+-                <groupId>de.perdian.maven.plugins</groupId>
+-                <artifactId>macosappbundler-maven-plugin</artifactId>
+-                <version>1.15.0</version>
+-                <configuration>
+-                    <plist>
+-                        <CFBundleIconFile>dmg/muonssh-logo.icns</CFBundleIconFile>
+-                        <CFBundleDisplayName>Muon</CFBundleDisplayName>
+-                        <CFBundleDevelopmentRegion>English</CFBundleDevelopmentRegion>
+-                        <JVMMainClassName>muon.app.App</JVMMainClassName>
+-                        <JVMVersion>11+</JVMVersion>
+-                    </plist>
+-                    <!--
+-                    Uncomment it to build .dmg file
+-                    <dmg>
+-                        <generate>true</generate>
+-                    </dmg>
+-                    -->
+-                </configuration>
+-                <executions>
+-                    <execution>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>bundle</goal>
+-                        </goals>
+-                    </execution>
+-                </executions>
+-            </plugin>
+         </plugins>
+     </build>
+     <repositories>
diff --git a/pkgs/by-name/mu/muon-ssh/package.nix b/pkgs/by-name/mu/muon-ssh/package.nix
new file mode 100644
index 000000000000..b987e88d9565
--- /dev/null
+++ b/pkgs/by-name/mu/muon-ssh/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  maven,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+  jre_minimal,
+}:
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.desktop"
+      "java.naming"
+    ];
+  };
+in
+maven.buildMavenPackage rec {
+  pname = "muon-ssh";
+  version = "3.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "devlinx9";
+    repo = "muon-ssh";
+    tag = "v${version}";
+    hash = "sha256-Ys82bXZFuHNOhpIYj5Ip7tNLZ8+mStbs5l8y2rB2btI=";
+  };
+
+  patches = [
+    # removes builders for .exe, .deb, .dmg as they are not needed on nix and create issues while building as they use dynamically linked executables
+    ./no-builders.patch
+
+    # replaces the out-of-date repository with the correct one (see https://github.com/devlinx9/muon-ssh/issues/131#issuecomment-2881808405)
+    ./jediterm.patch
+  ];
+
+  mvnHash = "sha256-df7Nj5SboVXKmRTsFELK2Pdb1NM8rySYLcSU/Ex8LFw=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "muon-ssh";
+      exec = meta.mainProgram;
+      icon = "muon-ssh";
+      desktopName = "Muon SSH";
+      genericName = meta.description;
+      categories = [
+        "Network"
+        "RemoteAccess"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/muon-ssh
+    install -Dm644 muon-app/target/muonssh_${version}.jar $out/share/muon-ssh/muon-ssh.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/muon-ssh \
+      --add-flags "-jar $out/share/muon-ssh/muon-ssh.jar"
+
+    install -Dm644 "muon-app/src/main/resources/muon.png" "$out/usr/share/icons/hicolor/256x256/apps/muon-ssh.png"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Graphical SFTP client and terminal emulator (SSH) with helpful utilities";
+    homepage = "https://github.com/devlinx9/muon-ssh";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ quio ];
+    mainProgram = "muon-ssh";
+    platforms = lib.platforms.linux;
+  };
+}
