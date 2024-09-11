From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openrefine: fix maven plugin versions
Date: Wed, 11 Sep 2024 21:34:55 +0000
Message-ID: <341258.patch.b21f2306a5fc@nixpkgs.nixlore.dev>
In-Reply-To: <341258@nixpkgs.nixlore.dev>
References: <341258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341258/commits/b21f2306a5fc72d56835b850df189ba57696c868
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openrefine/default.nix       |  4 +-
 .../fix-maven-plugin-versions.patch           | 55 +++++++++++++++++++
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/misc/openrefine/fix-maven-plugin-versions.patch

diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
index 6d169db23b92..8215153507ae 100644
--- a/pkgs/applications/science/misc/openrefine/default.nix
+++ b/pkgs/applications/science/misc/openrefine/default.nix
@@ -47,13 +47,15 @@ in maven.buildMavenPackage {
 
   pname = "openrefine";
 
+  patches = [ ./fix-maven-plugin-versions.patch ];
+
   postPatch = ''
     cp -r ${npmPkg} main/webapp/modules/core/3rdparty
   '';
 
   mvnJdk = jdk;
   mvnParameters = "-pl !packaging";
-  mvnHash = "sha256-AuZp+uq5bmb4gnzKvqXeTmBrsCT6qmJOrwtJq9iCkRQ=";
+  mvnHash = "sha256-gJq9MyoLuSAEh2MKrToVsHfiKqYmxwBRULDniAuKc+w=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/science/misc/openrefine/fix-maven-plugin-versions.patch b/pkgs/applications/science/misc/openrefine/fix-maven-plugin-versions.patch
new file mode 100644
index 000000000000..960576414211
--- /dev/null
+++ b/pkgs/applications/science/misc/openrefine/fix-maven-plugin-versions.patch
@@ -0,0 +1,55 @@
+diff --git a/pom.xml b/pom.xml
+index 49284c4..4a72009 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -368,6 +368,50 @@
+                 </execution>
+             </executions>
+         </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-enforcer-plugin</artifactId>
++        <version>3.5.0</version>
++        <executions>
++          <execution>
++            <id>require-all-plugin-versions-to-be-set</id>
++            <phase>validate</phase>
++            <goals>
++              <goal>enforce</goal>
++            </goals>
++            <configuration>
++              <rules>
++                <requirePluginVersions />
++              </rules>
++            </configuration>
++          </execution>
++        </executions>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-site-plugin</artifactId>
++        <version>3.20.0</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-clean-plugin</artifactId>
++        <version>${maven-clean-plugin.version}</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-install-plugin</artifactId>
++        <version>3.1.3</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-deploy-plugin</artifactId>
++        <version>${maven-clean-plugin.version}</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-jar-plugin</artifactId>
++        <version>${maven-jar-plugin.version}</version>
++      </plugin>
+     </plugins>
+   </build>
+ 
