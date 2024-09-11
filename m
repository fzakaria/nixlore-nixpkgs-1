From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] commafeed: fix maven plugin versions
Date: Wed, 11 Sep 2024 21:34:52 +0000
Message-ID: <341258.patch.32d992d30b15@nixpkgs.nixlore.dev>
In-Reply-To: <341258@nixpkgs.nixlore.dev>
References: <341258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341258/commits/32d992d30b15f6ad0ce3999a892af77e5a73c405
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../commafeed/fix-maven-plugin-versions.patch | 65 +++++++++++++++++++
 pkgs/by-name/co/commafeed/package.nix         |  4 +-
 2 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/commafeed/fix-maven-plugin-versions.patch

diff --git a/pkgs/by-name/co/commafeed/fix-maven-plugin-versions.patch b/pkgs/by-name/co/commafeed/fix-maven-plugin-versions.patch
new file mode 100644
index 000000000000..89cb6e3627a3
--- /dev/null
+++ b/pkgs/by-name/co/commafeed/fix-maven-plugin-versions.patch
@@ -0,0 +1,65 @@
+diff --git a/pom.xml b/pom.xml
+index da9fb82..3312c6f 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -35,6 +35,60 @@
+ 					</compilerArgs>
+ 				</configuration>
+ 			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-enforcer-plugin</artifactId>
++				<version>3.5.0</version>
++				<executions>
++					<execution>
++						<id>require-all-plugin-versions-to-be-set</id>
++						<phase>validate</phase>
++						<goals>
++							<goal>enforce</goal>
++						</goals>
++						<configuration>
++							<rules>
++								<requirePluginVersions />
++							</rules>
++						</configuration>
++					</execution>
++				</executions>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-clean-plugin</artifactId>
++				<version>3.4.0</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-install-plugin</artifactId>
++				<version>3.1.3</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-site-plugin</artifactId>
++				<version>3.20.0</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-deploy-plugin</artifactId>
++				<version>3.1.3</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-surefire-plugin</artifactId>
++				<version>3.3.1</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-jar-plugin</artifactId>
++				<version>3.4.2</version>
++			</plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-resources-plugin</artifactId>
++				<version>3.3.1</version>
++			</plugin>
+ 		</plugins>
+ 	</build>
+ 
diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 297d36ddb179..2685d13d469e 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -52,7 +52,9 @@ maven.buildMavenPackage {
 
   pname = "commafeed";
 
-  mvnHash = "sha256-7nm8Cz05Qa44TMC0ioklvKAXQnE9J2wUDZFXLQt2A1w=";
+  patches = [ ./fix-maven-plugin-versions.patch ];
+
+  mvnHash = "sha256-Tr5HyvB/VboLLN6lJbkfGmUUNMsYqaDAbcg3GHrOENY=";
 
   mvnParameters = lib.escapeShellArgs [
     "-Dskip.installnodenpm"
