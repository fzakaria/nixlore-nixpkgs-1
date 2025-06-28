From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forge-mtg: 1.6.65 -> 2.0.05
Date: Sat, 28 Jun 2025 00:26:39 +0000
Message-ID: <420657.patch.8ab7ff673ef4@nixpkgs.nixlore.dev>
In-Reply-To: <420657@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657/commits/8ab7ff673ef4b84a83b281ee918efbb22ab1bcfc
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* updating install phase to copy file paths from their new locations

* ensuring forge-adventure has libGl so it can launch

* add mvnParameters to avoid building unnecessary packages from forge monorepo

* add desktop entry file

* update project homepage
---
 pkgs/by-name/fo/forge-mtg/no-launch4j.patch | 429 +++-----------------
 pkgs/by-name/fo/forge-mtg/package.nix       |  75 +++-
 2 files changed, 113 insertions(+), 391 deletions(-)

diff --git a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
index 7e9d9f4790a0..02731aa16fdb 100644
--- a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
+++ b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
@@ -1,396 +1,85 @@
-diff --git a/forge-adventure/pom.xml b/forge-adventure/pom.xml
-index b35356ea76..b7ab1c775b 100644
---- a/forge-adventure/pom.xml
-+++ b/forge-adventure/pom.xml
-@@ -47,131 +47,6 @@
-                 </configuration>
-             </plugin>
- 
--            <plugin>
--                    <groupId>com.akathist.maven.plugins.launch4j</groupId>
--                    <artifactId>launch4j-maven-plugin</artifactId>
--                    <version>1.7.25</version>
--                    <executions>
--                        <execution>
--                            <id>l4j-adv</id>
--                            <phase>package</phase>
--                            <goals>
--                                <goal>launch4j</goal>
--                            </goals>
--                            <configuration>
--                                <headerType>gui</headerType>
--                                <outfile>${project.build.directory}/forge-adventure-editor-java8.exe</outfile>
--                                <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
--                                <dontWrapJar>true</dontWrapJar>
--                                <errTitle>forge</errTitle>
--                                <icon>src/main/config/forge-adventure-editor.ico</icon>
--                                <classPath>
--                                    <mainClass>forge.adventure.Main</mainClass>
--                                    <addDependencies>false</addDependencies>
--                                    <preCp>anything</preCp>
--                                </classPath>
--                                <jre>
--                                    <minVersion>1.8.0</minVersion>
--                                    <maxHeapSize>4096</maxHeapSize>
--                                    <opts>
--                                        <opt>-Dfile.encoding=UTF-8</opt>
--                                    </opts>
--                                </jre>
--                                <versionInfo>
--                                    <fileVersion>
--                                        1.0.0.0
--                                    </fileVersion>
--                                    <txtFileVersion>
--                                        1.0.0.0
--                                    </txtFileVersion>
--                                    <fileDescription>Forge</fileDescription>
--                                    <copyright>Forge</copyright>
--                                    <productVersion>
--                                        1.0.0.0
--                                    </productVersion>
--                                    <txtProductVersion>
--                                        1.0.0.0
--                                    </txtProductVersion>
--                                    <productName>forge-adventure-editor</productName>
--                                    <internalName>forge-adventure-editor</internalName>
--                                    <originalFilename>forge-adventure-editor-java8.exe</originalFilename>
--                                </versionInfo>
--                            </configuration>
--                        </execution>
--                        <!--extra-->
--                        <execution>
--                            <id>l4j-adv2</id>
--                            <phase>package</phase>
--                            <goals>
--                                <goal>launch4j</goal>
--                            </goals>
--                            <configuration>
--                                <headerType>gui</headerType>
--                                <outfile>${project.build.directory}/forge-adventure-editor.exe</outfile>
--                                <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
--                                <dontWrapJar>true</dontWrapJar>
--                                <errTitle>forge</errTitle>
--                                <downloadUrl>https://www.oracle.com/java/technologies/downloads/</downloadUrl>
--                                <icon>src/main/config/forge-adventure-editor.ico</icon>
--                                <classPath>
--                                    <mainClass>forge.adventure.Main</mainClass>
--                                    <addDependencies>false</addDependencies>
--                                    <preCp>anything</preCp>
--                                </classPath>
--                                <jre>
--                                    <minVersion>11.0.1</minVersion>
--                                    <jdkPreference>jdkOnly</jdkPreference>
--                                    <maxHeapSize>4096</maxHeapSize>
--                                    <opts>
--                                        <opt>-Dfile.encoding=UTF-8</opt>
--                                        <opt>--add-opens java.base/java.lang=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.math=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/jdk.internal.misc=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.nio=ALL-UNNAMED</opt>
--                                        <opt>--add-opens=java.base/sun.nio.ch=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.util=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.lang.reflect=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.text=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/java.awt=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/java.awt.font=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/java.awt.image=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/java.awt.color=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/sun.awt.image=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/javax.swing=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/javax.swing.border=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/javax.swing.event=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/sun.swing=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.desktop/java.beans=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.util.concurrent=ALL-UNNAMED</opt>
--                                        <opt>--add-opens java.base/java.net=ALL-UNNAMED</opt>
--                                        <opt>-Dio.netty.tryReflectionSetAccessible=true</opt>
--                                    </opts>
--                                </jre>
--                                <versionInfo>
--                                    <fileVersion>
--                                        1.0.0.0
--                                    </fileVersion>
--                                    <txtFileVersion>
--                                        1.0.0.0
--                                    </txtFileVersion>
--                                    <fileDescription>Forge</fileDescription>
--                                    <copyright>Forge</copyright>
--                                    <productVersion>
--                                        1.0.0.0
--                                    </productVersion>
--                                    <txtProductVersion>
--                                        1.0.0.0
--                                    </txtProductVersion>
--                                    <productName>forge-adventure-editor</productName>
--                                    <internalName>forge-adventure-editor</internalName>
--                                    <originalFilename>forge-adventure-editor.exe</originalFilename>
--                                </versionInfo>
--                            </configuration>
--                        </execution>
--                        <!--extra-->
--                    </executions>
--            </plugin>
--
-             <plugin>
-                 <groupId>com.google.code.maven-replacer-plugin</groupId>
-                 <artifactId>replacer</artifactId>
 diff --git a/forge-gui-desktop/pom.xml b/forge-gui-desktop/pom.xml
-index 3b74663b04..f0e324b69c 100644
+index dfe902e6b9..6fe3382f27 100644
 --- a/forge-gui-desktop/pom.xml
 +++ b/forge-gui-desktop/pom.xml
-@@ -282,59 +282,6 @@
-             <id>windows-linux-release</id>
-             <build>
-                 <plugins>
--                    <plugin>
--                        <groupId>com.akathist.maven.plugins.launch4j</groupId>
--                        <artifactId>launch4j-maven-plugin</artifactId>
--                        <version>2.1.2</version>
--                        <executions>
--                            <execution>
--                                <id>l4j-gui</id>
--                                <phase>package</phase>
--                                <goals>
--                                    <goal>launch4j</goal>
--                                </goals>
--                                <configuration>
--                                    <headerType>gui</headerType>
--                                    <outfile>${project.build.directory}/forge-java8.exe</outfile>
--                                    <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
--                                    <dontWrapJar>true</dontWrapJar>
--                                    <errTitle>forge</errTitle>
--                                    <icon>src/main/config/forge.ico</icon>
--                                    <classPath>
--                                        <mainClass>forge.view.Main</mainClass>
--                                        <addDependencies>false</addDependencies>
--                                        <preCp>anything</preCp>
--                                    </classPath>
--                                    <jre>
--                                        <minVersion>1.8.0</minVersion>
--                                        <maxHeapSize>4096</maxHeapSize>
--                                        <opts>
--                                            <opt>-Dfile.encoding=UTF-8</opt>
--                                        </opts>
--                                    </jre>
--                                    <versionInfo>
--                                        <fileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </fileVersion>
--                                        <txtFileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtFileVersion>
--                                        <fileDescription>Forge</fileDescription>
--                                        <copyright>Forge</copyright>
--                                        <productVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </productVersion>
--                                        <txtProductVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtProductVersion>
--                                        <productName>Forge</productName>
--                                        <internalName>forge</internalName>
--                                        <originalFilename>forge-java8.exe</originalFilename>
--                                    </versionInfo>
--                                </configuration>
--                            </execution>
--                        </executions>
--                    </plugin>
- 
-                     <plugin>
-                         <groupId>org.apache.maven.plugins</groupId>
-@@ -447,130 +394,6 @@
-             <id>windows-linux</id>
-             <build>
-                 <plugins>
--                    <plugin>
--                        <groupId>com.akathist.maven.plugins.launch4j</groupId>
--                        <artifactId>launch4j-maven-plugin</artifactId>
--                        <version>2.1.2</version>
--                        <executions>
--                            <execution>
--                                <id>l4j-gui</id>
--                                <phase>package</phase>
--                                <goals>
--                                    <goal>launch4j</goal>
--                                </goals>
--                                <configuration>
--                                    <headerType>gui</headerType>
--                                    <outfile>${project.build.directory}/forge-java8.exe</outfile>
--                                    <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
--                                    <dontWrapJar>true</dontWrapJar>
--                                    <errTitle>forge</errTitle>
--                                    <icon>src/main/config/forge.ico</icon>
--                                    <classPath>
--                                        <mainClass>forge.view.Main</mainClass>
--                                        <addDependencies>false</addDependencies>
--                                        <preCp>anything</preCp>
--                                    </classPath>
--                                    <jre>
--                                        <minVersion>1.8.0</minVersion>
--                                        <maxHeapSize>4096</maxHeapSize>
--                                        <opts>
--                                            <opt>-Dfile.encoding=UTF-8</opt>
--                                        </opts>
--                                    </jre>
--                                    <versionInfo>
--                                        <fileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </fileVersion>
--                                        <txtFileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtFileVersion>
--                                        <fileDescription>Forge</fileDescription>
--                                        <copyright>Forge</copyright>
--                                        <productVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </productVersion>
--                                        <txtProductVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtProductVersion>
--                                        <productName>Forge</productName>
--                                        <internalName>forge</internalName>
--                                        <originalFilename>forge-java8.exe</originalFilename>
--                                    </versionInfo>
--                                </configuration>
--                            </execution>
--                            <!--extra-->
--                            <execution>
--                                <id>l4j-gui2</id>
--                                <phase>package</phase>
--                                <goals>
--                                    <goal>launch4j</goal>
--                                </goals>
--                                <configuration>
--                                    <headerType>gui</headerType>
--                                    <outfile>${project.build.directory}/forge.exe</outfile>
--                                    <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
--                                    <dontWrapJar>true</dontWrapJar>
--                                    <errTitle>forge</errTitle>
--                                    <downloadUrl>https://www.oracle.com/java/technologies/downloads/</downloadUrl>
--                                    <icon>src/main/config/forge.ico</icon>
--                                    <classPath>
--                                        <mainClass>forge.view.Main</mainClass>
--                                        <addDependencies>false</addDependencies>
--                                        <preCp>anything</preCp>
--                                    </classPath>
--                                    <jre>
--                                        <minVersion>11.0.1</minVersion>
--                                        <jdkPreference>jdkOnly</jdkPreference>
--                                        <maxHeapSize>4096</maxHeapSize>
--                                        <opts>
--                                            <opt>-Dfile.encoding=UTF-8</opt>
--                                            <opt>--add-opens java.base/java.lang=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.math=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/jdk.internal.misc=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.nio=ALL-UNNAMED</opt>
--                                            <opt>--add-opens=java.base/sun.nio.ch=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.util=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.lang.reflect=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.text=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/java.awt=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/java.awt.font=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/java.awt.image=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/java.awt.color=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/sun.awt.image=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/javax.swing=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/javax.swing.border=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/javax.swing.event=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/sun.swing=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.desktop/java.beans=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.util.concurrent=ALL-UNNAMED</opt>
--                                            <opt>--add-opens java.base/java.net=ALL-UNNAMED</opt>
--                                            <opt>-Dio.netty.tryReflectionSetAccessible=true</opt>
--                                        </opts>
--                                    </jre>
--                                    <versionInfo>
--                                        <fileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </fileVersion>
--                                        <txtFileVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtFileVersion>
--                                        <fileDescription>Forge</fileDescription>
--                                        <copyright>Forge</copyright>
--                                        <productVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </productVersion>
--                                        <txtProductVersion>
--                                            ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
--                                        </txtProductVersion>
--                                        <productName>Forge</productName>
--                                        <internalName>forge</internalName>
--                                        <originalFilename>forge.exe</originalFilename>
--                                    </versionInfo>
--                                </configuration>
--                            </execution>
--                            <!--extra-->
--                        </executions>
--                    </plugin>
- 
-                     <plugin>
-                         <groupId>org.apache.maven.plugins</groupId>
-diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
-index e7439c1e3a..de0cbc16a1 100644
---- a/forge-gui-mobile-dev/pom.xml
-+++ b/forge-gui-mobile-dev/pom.xml
-@@ -64,130 +64,6 @@
-                     </replacements>
-                 </configuration>
+@@ -70,62 +70,6 @@
+                     </execution>
+                 </executions>
              </plugin>
 -            <plugin>
 -                <groupId>com.akathist.maven.plugins.launch4j</groupId>
 -                <artifactId>launch4j-maven-plugin</artifactId>
--                <version>1.7.25</version>
+-                <version>2.5.1</version>
 -                <executions>
 -                    <execution>
--                        <id>l4j-adv</id>
+-                        <id>l4j-gui</id>
 -                        <phase>package</phase>
 -                        <goals>
 -                            <goal>launch4j</goal>
 -                        </goals>
 -                        <configuration>
 -                            <headerType>gui</headerType>
--                            <outfile>${project.build.directory}/forge-adventure-java8.exe</outfile>
+-                            <outfile>${project.build.directory}/forge.exe</outfile>
 -                            <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
 -                            <dontWrapJar>true</dontWrapJar>
 -                            <errTitle>forge</errTitle>
--                            <icon>src/main/config/forge-adventure.ico</icon>
+-                            <downloadUrl>https://bell-sw.com/pages/downloads/#jdk-17-lts</downloadUrl>
+-                            <icon>src/main/config/forge.ico</icon>
 -                            <classPath>
--                                <mainClass>forge.app.Main</mainClass>
+-                                <mainClass>forge.view.Main</mainClass>
 -                                <addDependencies>false</addDependencies>
 -                                <preCp>anything</preCp>
 -                            </classPath>
 -                            <jre>
--                                <minVersion>1.8.0</minVersion>
+-                                <minVersion>17</minVersion>
+-                                <requiresJdk>true</requiresJdk>
 -                                <maxHeapSize>4096</maxHeapSize>
 -                                <opts>
--                                    <opt>-Dfile.encoding=UTF-8</opt>
+-                                    <opt>${mandatory.java.args}</opt>
+-                                    <opt>${addopen.java.args}</opt>
 -                                </opts>
 -                            </jre>
 -                            <versionInfo>
 -                                <fileVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </fileVersion>
 -                                <txtFileVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </txtFileVersion>
 -                                <fileDescription>Forge</fileDescription>
 -                                <copyright>Forge</copyright>
 -                                <productVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </productVersion>
 -                                <txtProductVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </txtProductVersion>
--                                <productName>forge-adventure</productName>
--                                <internalName>forge-adventure</internalName>
--                                <originalFilename>forge-adventure-java8.exe</originalFilename>
+-                                <productName>Forge</productName>
+-                                <internalName>forge</internalName>
+-                                <originalFilename>forge.exe</originalFilename>
 -                            </versionInfo>
 -                        </configuration>
 -                    </execution>
--                    <!--extra-->
+-                </executions>
+-            </plugin>
+             <plugin>
+                 <groupId>com.google.code.maven-replacer-plugin</groupId>
+                 <artifactId>replacer</artifactId>
+diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
+index 168ecba1dc..748dbf47b7 100644
+--- a/forge-gui-mobile-dev/pom.xml
++++ b/forge-gui-mobile-dev/pom.xml
+@@ -60,57 +60,6 @@
+                     <target>17</target>
+                 </configuration>
+             </plugin>
+-            <plugin>
+-                <groupId>com.akathist.maven.plugins.launch4j</groupId>
+-                <artifactId>launch4j-maven-plugin</artifactId>
+-                <version>2.5.1</version>
+-                <executions>
 -                    <execution>
--                        <id>l4j-adv2</id>
+-                        <id>l4j-adv</id>
 -                        <phase>package</phase>
 -                        <goals>
 -                            <goal>launch4j</goal>
@@ -401,40 +90,14 @@ index e7439c1e3a..de0cbc16a1 100644
 -                            <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
 -                            <dontWrapJar>true</dontWrapJar>
 -                            <errTitle>forge</errTitle>
--                            <downloadUrl>https://www.oracle.com/java/technologies/downloads/</downloadUrl>
+-                            <downloadUrl>https://bell-sw.com/pages/downloads/#jdk-17-lts</downloadUrl>
 -                            <icon>src/main/config/forge-adventure.ico</icon>
--                            <classPath>
--                                <mainClass>forge.app.Main</mainClass>
--                                <addDependencies>false</addDependencies>
--                                <preCp>anything</preCp>
--                            </classPath>
 -                            <jre>
--                                <minVersion>11.0.1</minVersion>
--                                <jdkPreference>jdkOnly</jdkPreference>
+-                                <minVersion>17</minVersion>
+-                                <requiresJdk>true</requiresJdk>
 -                                <maxHeapSize>4096</maxHeapSize>
 -                                <opts>
--                                    <opt>-Dfile.encoding=UTF-8</opt>
--                                    <opt>--add-opens java.base/java.lang=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.math=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/jdk.internal.misc=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.nio=ALL-UNNAMED</opt>
--                                    <opt>--add-opens=java.base/sun.nio.ch=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.util=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.lang.reflect=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.text=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/java.awt=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/java.awt.font=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/java.awt.image=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/java.awt.color=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/sun.awt.image=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/javax.swing=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/javax.swing.border=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/javax.swing.event=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/sun.swing=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.desktop/java.beans=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.util.concurrent=ALL-UNNAMED</opt>
--                                    <opt>--add-opens java.base/java.net=ALL-UNNAMED</opt>
--                                    <opt>-Dio.netty.tryReflectionSetAccessible=true</opt>
+-                                    <opt>${mandatory.java.args}</opt>
 -                                </opts>
 -                            </jre>
 -                            <versionInfo>
@@ -462,5 +125,5 @@ index e7439c1e3a..de0cbc16a1 100644
 -                </executions>
 -            </plugin>
              <plugin>
-                 <artifactId>maven-assembly-plugin</artifactId>
-                 <configuration>
+                 <groupId>com.google.code.maven-replacer-plugin</groupId>
+                 <artifactId>replacer</artifactId>
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index dedce0dd3cd3..683fe9a51f31 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -6,16 +6,20 @@
   maven,
   makeWrapper,
   openjdk,
+  libGL,
+  makeDesktopItem,
+  copyDesktopItems,
+  imagemagick,
 }:
 
 let
-  version = "1.6.65";
+  version = "2.0.05";
 
   src = fetchFromGitHub {
     owner = "Card-Forge";
     repo = "forge";
     rev = "forge-${version}";
-    hash = "sha256-MCJl3nBHbX/O24bzD4aQ12eMWxYY2qJC5vomvtsIBek=";
+    hash = "sha256-71CZBI4FvN5X7peDjhv+0cdTYv8hWwzM8ePdvQSb6QI=";
   };
 
   # launch4j downloads and runs a native binary during the package phase.
@@ -26,11 +30,56 @@ maven.buildMavenPackage {
   pname = "forge-mtg";
   inherit version src patches;
 
-  mvnHash = "sha256-ouF0Ja3oGrlUCcT0PzI5i9FQ+oLdEhE/LvhJ0QGErvI=";
+  mvnHash = "sha256-krPOUaJTo5i3imkDvEkBJH3W01y1KypdvitqmZ5JMMA=";
 
   doCheck = false; # Needs a running Xorg
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    imagemagick
+  ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "forge";
+      exec = "forge";
+      actions = {
+        forge-adventure = {
+          exec = "forge-adventure";
+          name = "Play Adventure";
+        };
+        forge-adventure-editor = {
+          exec = "forge-adventure-editor";
+          name = "Adventure Editor";
+        };
+        forge-classic = {
+          exec = "forge";
+          name = "Play Classic";
+        };
+      };
+      icon = "forge-mtg";
+      comment = "Magic: the Gathering card game with rules enforcement";
+      desktopName = "Forge MTG";
+      genericName = "Card Game";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+      keywords = [
+        "Magic"
+        "MTG"
+        "Card Game"
+        "Trading Card Game"
+        "TCG"
+      ];
+    })
+  ];
+
+  mvnParameters = lib.escapeShellArgs [
+    "-pl"
+    ":adventure-editor,:forge-gui-desktop,:forge-gui-mobile-dev" # forge-gui-mobile-dev is required for forge-adventure
+    "--also-make"
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -40,16 +89,25 @@ maven.buildMavenPackage {
       forge-gui-desktop/target/forge-gui-desktop-${version}-jar-with-dependencies.jar \
       forge-gui-mobile-dev/target/forge-adventure.sh \
       forge-gui-mobile-dev/target/forge-gui-mobile-dev-${version}-jar-with-dependencies.jar \
-      forge-adventure/target/forge-adventure-editor.sh \
-      forge-adventure/target/forge-adventure-${version}-jar-with-dependencies.jar \
+      adventure-editor/target/adventure-editor-jar-with-dependencies.jar \
       forge-gui/res \
       $out/share/forge
+    cp adventure-editor/target/adventure-editor.sh $out/share/forge/forge-adventure-editor.sh
+
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    magick AppIcon.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/forge-mtg.png
+
     runHook postInstall
   '';
 
   preFixup = ''
     for commandToInstall in forge forge-adventure forge-adventure-editor; do
       chmod 555 $out/share/forge/$commandToInstall.sh
+      PREFIX_CMD=""
+      if [ "$commandToInstall" = "forge-adventure" ]; then
+        PREFIX_CMD="--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}"
+      fi
+
       makeWrapper $out/share/forge/$commandToInstall.sh $out/bin/$commandToInstall \
         --prefix PATH : ${
           lib.makeBinPath [
@@ -59,13 +117,14 @@ maven.buildMavenPackage {
           ]
         } \
         --set JAVA_HOME ${openjdk}/lib/openjdk \
-        --set SENTRY_DSN ""
+        --set SENTRY_DSN "" \
+        $PREFIX_CMD
     done
   '';
 
   meta = with lib; {
     description = "Magic: the Gathering card game with rules enforcement";
-    homepage = "https://www.slightlymagic.net/forum/viewforum.php?f=26";
+    homepage = "https://card-forge.github.io/forge";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ eigengrau ];
   };
