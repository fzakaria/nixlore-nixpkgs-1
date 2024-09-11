From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] h2: fix maven plugin versions
Date: Wed, 11 Sep 2024 21:34:53 +0000
Message-ID: <341258.patch.7b95debd418f@nixpkgs.nixlore.dev>
In-Reply-To: <341258@nixpkgs.nixlore.dev>
References: <341258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341258/commits/7b95debd418f84ad1194af0a240352dd9d4d7004
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../h2/h2/fix-maven-plugin-versions.patch     | 60 +++++++++++++++++++
 pkgs/by-name/h2/h2/package.nix                |  4 +-
 2 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/h2/h2/fix-maven-plugin-versions.patch

diff --git a/pkgs/by-name/h2/h2/fix-maven-plugin-versions.patch b/pkgs/by-name/h2/h2/fix-maven-plugin-versions.patch
new file mode 100644
index 000000000000..b3663547e809
--- /dev/null
+++ b/pkgs/by-name/h2/h2/fix-maven-plugin-versions.patch
@@ -0,0 +1,60 @@
+diff --git a/h2/pom.xml b/h2/pom.xml
+index b748989..bf72f7b 100644
+--- a/h2/pom.xml
++++ b/h2/pom.xml
+@@ -289,6 +289,55 @@
+         </configuration>
+       </plugin>
+ 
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
++        <artifactId>maven-compiler-plugin</artifactId>
++        <version>3.13.0</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-clean-plugin</artifactId>
++        <version>3.4.0</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-install-plugin</artifactId>
++        <version>3.1.3</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-site-plugin</artifactId>
++        <version>3.20.0</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-resources-plugin</artifactId>
++        <version>3.3.1</version>
++      </plugin>
++      <plugin>
++        <groupId>org.apache.maven.plugins</groupId>
++        <artifactId>maven-deploy-plugin</artifactId>
++        <version>3.1.3</version>
++      </plugin>
+     </plugins>
+   </build>
+ 
diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index 004d48011133..956a4a141c06 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -23,8 +23,10 @@ maven.buildMavenPackage rec {
     hash = "sha256-voqQ4JqYkHRxVdxMGsHmKirQXMP7s44rTXeasWWW2Jw=";
   };
 
+  patches = [ ./fix-maven-plugin-versions.patch ];
+
   mvnParameters = "-f h2/pom.xml";
-  mvnHash = "sha256-ue1X0fswi3C9uqJ/cVCf/qd2XStMve1k1qA+IsREOGk=";
+  mvnHash = "sha256-qPhYrodP/9Eb6jQqXpkX/17NJJJeqkMjFamTlMp7u7Y=";
 
   nativeBuildInputs = [ makeWrapper ];
 
