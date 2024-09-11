From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] runelite: fix maven plugin versions
Date: Wed, 11 Sep 2024 21:34:54 +0000
Message-ID: <341258.patch.483c67d95af2@nixpkgs.nixlore.dev>
In-Reply-To: <341258@nixpkgs.nixlore.dev>
References: <341258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341258/commits/483c67d95af2db98c42e2fb66980273b6f9b5e8f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runelite/default.nix               |  5 +-
 .../runelite/fix-maven-plugin-versions.patch  | 55 +++++++++++++++++++
 2 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/games/runelite/fix-maven-plugin-versions.patch

diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
index 101bfbe3b01a..398555a91948 100644
--- a/pkgs/games/runelite/default.nix
+++ b/pkgs/games/runelite/default.nix
@@ -21,12 +21,13 @@ maven.buildMavenPackage rec {
     hash = "sha256-ckeZ/7rACyZ5j+zzC5hv1NaXTi9q/KvOzMPTDd1crHQ=";
   };
 
+  patches = [ ./fix-maven-plugin-versions.patch ];
+
   mvnJdk = jdk17;
-  mvnHash = "sha256-FpfHtGIfo84z6v9/nzc47+JeIM43MR9mWhVOPSi0xhM=";
+  mvnHash = "sha256-eUP4L2Hz8nJdPfmTRkRGKm+suhwfaCSiea5n2W0qV6U=";
 
   desktop = makeDesktopItem {
     name = "RuneLite";
-    type = "Application";
     exec = "runelite";
     icon = "runelite";
     comment = "Open source Old School RuneScape client";
diff --git a/pkgs/games/runelite/fix-maven-plugin-versions.patch b/pkgs/games/runelite/fix-maven-plugin-versions.patch
new file mode 100644
index 000000000000..abfddec2303d
--- /dev/null
+++ b/pkgs/games/runelite/fix-maven-plugin-versions.patch
@@ -0,0 +1,55 @@
+diff --git a/pom.xml b/pom.xml
+index 3859ea8..2001e73 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -383,6 +383,50 @@
+ 					</locks>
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
++            </plugin>
++			<plugin>
++				<groupId>org.apache.maven.plugins</groupId>
++				<artifactId>maven-surefire-plugin</artifactId>
++				<version>3.3.1</version>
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
+ 		</plugins>
+ 		<extensions>
+ 			<extension>
