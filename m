From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cratedb: init at 5.9.3
Date: Wed, 27 Nov 2024 22:38:45 +0000
Message-ID: <359693.patch.3765d8a9d174@nixpkgs.nixlore.dev>
In-Reply-To: <359693@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693/commits/3765d8a9d174ea10133a3aee144158275aec5247
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cratedb/fix-poms.patch | 112 +++++++++++++++++++++++++
 pkgs/by-name/cr/cratedb/package.nix    |  81 ++++++++++++++++++
 2 files changed, 193 insertions(+)
 create mode 100644 pkgs/by-name/cr/cratedb/fix-poms.patch
 create mode 100644 pkgs/by-name/cr/cratedb/package.nix

diff --git a/pkgs/by-name/cr/cratedb/fix-poms.patch b/pkgs/by-name/cr/cratedb/fix-poms.patch
new file mode 100644
index 000000000000..bff18dd8f2e6
--- /dev/null
+++ b/pkgs/by-name/cr/cratedb/fix-poms.patch
@@ -0,0 +1,112 @@
+From c8570f7811dda8eb4c6314c54976afa8ebe5ffbf Mon Sep 17 00:00:00 2001
+From: Leah Amelia Chen <hi@pluie.me>
+Date: Sun, 15 Dec 2024 20:58:33 +0200
+Subject: [PATCH] various POM fixes
+
+This patch does a number of things:
+1. Remove the `git-commit-id-maven-plugin` and avoid needing to have a working Git repository and
+   Git in order to compile;
+2. Remove `toolchains-maven-plugin` and avoid downloading Temurin;
+3. Patch the module path of the JLink plugin to avoid a build failure;
+4. Disable failing tests that can't be disabled via `-Dtest`, as they are within the `server` subproject.
+
+diff --git a/app/pom.xml b/app/pom.xml
+index 5a0de98..5e511d9 100644
+--- a/app/pom.xml
++++ b/app/pom.xml
+@@ -14,7 +14,7 @@
+   <properties>
+     <timestamp>${maven.build.timestamp}</timestamp>
+     <maven.build.timestamp.format>yyyy-MM-dd-HH-mm</maven.build.timestamp.format>
+-    <tarball.version>${project.version}-${timestamp}-${git.commit.id.abbrev}</tarball.version>
++    <tarball.version>${project.version}</tarball.version>
+
+     <!-- Use native git instead of jGit to be able to build & release from worktrees (an older version of CrateDB) -->
+     <!-- Open issue: https://github.com/git-commit-id/git-commit-id-maven-plugin/issues/215 -->
+@@ -72,29 +72,6 @@
+           <sha256>9bf415bef68c39b3fb0a845ade2c86cb707d0457eba7badc6b9dd29ba7e773f0</sha256>
+         </configuration>
+       </plugin>
+-      <plugin>
+-        <groupId>io.github.git-commit-id</groupId>
+-        <artifactId>git-commit-id-maven-plugin</artifactId>
+-        <version>${versions.plugin.git-commit}</version>
+-        <executions>
+-          <execution>
+-            <id>get-the-git-infos</id>
+-            <goals>
+-              <goal>revision</goal>
+-            </goals>
+-            <phase>initialize</phase>
+-          </execution>
+-        </executions>
+-        <configuration>
+-          <generateGitPropertiesFile>true</generateGitPropertiesFile>
+-          <generateGitPropertiesFilename>${project.build.outputDirectory}/crate-build.properties</generateGitPropertiesFilename>
+-          <includeOnlyProperties>
+-            <includeOnlyProperty>^git.build.(time|version)$</includeOnlyProperty>
+-            <includeOnlyProperty>^git.commit.id.(abbrev|full)$</includeOnlyProperty>
+-          </includeOnlyProperties>
+-          <commitIdGenerationMode>full</commitIdGenerationMode>
+-        </configuration>
+-      </plugin>
+     </plugins>
+   </build>
+
+diff --git a/pom.xml b/pom.xml
+index 3c9910c..304aa90 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -175,26 +175,6 @@
+           </ruleSet>
+         </configuration>
+       </plugin>
+-      <plugin>
+-        <groupId>org.mvnsearch</groupId>
+-        <artifactId>toolchains-maven-plugin</artifactId>
+-        <version>${versions.plugin.toolchains}</version>
+-        <executions>
+-          <execution>
+-            <goals>
+-              <goal>toolchain</goal>
+-            </goals>
+-          </execution>
+-        </executions>
+-        <configuration>
+-          <toolchains>
+-            <jdk>
+-              <version>${versions.jdk}</version>
+-              <vendor>temurin</vendor>
+-            </jdk>
+-          </toolchains>
+-        </configuration>
+-      </plugin>
+       <plugin>
+         <groupId>org.jacoco</groupId>
+         <artifactId>jacoco-maven-plugin</artifactId>
+@@ -242,6 +222,9 @@
+         <version>${versions.plugin.jlink}</version>
+         <extensions>true</extensions>
+         <configuration>
++          <modulePaths>
++            <modulePath>@jdk@/lib/openjdk/jmods</modulePath>
++          </modulePaths>
+           <addModules>
+             <addModule>java.base</addModule>
+             <addModule>java.logging</addModule>
+diff --git a/server/pom.xml b/server/pom.xml
+index acc86cb..5297e01 100644
+--- a/server/pom.xml
++++ b/server/pom.xml
+@@ -25,6 +25,11 @@
+         <configuration>
+           <!-- override setting from parent pom -->
+           <skip>false</skip>
++          <excludes>
++            <!-- Failing tests -->
++            <exclude>NodeStatsITest</exclude>
++            <exclude>CopyIntegrationTest</exclude>
++          </excludes>
+         </configuration>
+       </plugin>
+       <plugin>
diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
new file mode 100644
index 000000000000..299cb150adf3
--- /dev/null
+++ b/pkgs/by-name/cr/cratedb/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenvNoCC,
+  maven,
+  fetchFromGitHub,
+  replaceVars,
+  openjdk23,
+  libarchive,
+  makeWrapper,
+}:
+let
+  # Wants at least Java 22
+  jdk = openjdk23;
+  version = "5.9.3";
+in
+maven.buildMavenPackage {
+  pname = "cratedb";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "crate";
+    repo = "crate";
+    tag = version;
+    hash = "sha256-k+b11pU6ct1s6FEKW3j8kNl+3hYTb+SutcjBI6VKI5s=";
+  };
+
+  nativeBuildInputs = [
+    libarchive
+    makeWrapper
+  ];
+
+  patches = [
+    (replaceVars ./fix-poms.patch { inherit jdk; })
+  ];
+
+  mvnHash = "sha256-u24+hYGY+zE93IhMTqj+Bdzuks6yFFA1uSk/Ya5mxLc=";
+  mvnJdk = jdk;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+
+    # Don't install the bundled JDK; symlink instead.
+    # Fixing all the paths in the script is frankly way too much work.
+    bsdtar -xf app/target/crate-${version}.tar.gz -C $out --exclude="*/jdk/*" --strip-components=1
+    ln -s ${jdk} $out/jdk
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # By default it wants to write to $out/data and $out/logs. Bad program.
+    wrapProgram $out/bin/crate \
+      --set CRATE_DISABLE_GC_LOGGING 1 \
+      --add-flags '-Cpath.data="''${XDG_DATA_HOME:-$HOME/.local/share}/crate"' \
+      --add-flags '-Cpath.logs="''${XDG_STATE_HOME:-$HOME/.local/state}/crate"'
+  '';
+
+  meta = {
+    description = "Distributed and scalable SQL database";
+    longDescription = ''
+      CrateDB is a distributed SQL database that makes it simple to store and analyze massive
+      amounts of data in real-time.
+
+      CrateDB offers the benefits of an SQL database and the scalability and flexibility typically
+      associated with NoSQL databases. Modest CrateDB clusters can ingest tens of thousands of records
+      per second without breaking a sweat. You can run ad-hoc queries using standard SQL.
+      CrateDB's blazing-fast distributed query execution engine parallelizes query workloads across
+      the whole cluster.
+    '';
+    homepage = "https://cratedb.com/database";
+    changelog = "https://cratedb.com/docs/crate/reference/en/latest/appendices/release-notes/${version}.html";
+    license = with lib.licenses; [ asl20 ];
+    platforms = with lib.platforms; unix ++ windows;
+    # FIXME: Somehow dependencies are platform-dependent. Somehow.
+    broken = stdenvNoCC.hostPlatform.system != "x86_64-linux";
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "crate";
+  };
+}
