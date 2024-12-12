From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Thu, 12 Dec 2024 10:27:25 +0000
Message-ID: <360031.c2538485056@nixpkgs.nixlore.dev>
In-Reply-To: <360031@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#issuecomment-2538485056
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this out again, using the following patch to resolve conflicts.
Although the conflicts were trivial, you may prefer to resolve them yourself manually.

Everything still seems to be working.

Merge commit patch
```patch
commit 0a3bc0c28412f0c4553ffc015b9c4ec8bed682a5
Merge: ba9b8451a33f 52969701252a
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Thu Dec 12 09:53:03 2024 +0000

    Merge remote-tracking branch 'upstream/master' into shadowrz/idea-pycharm-community-src-2024.3

diff --cc pkgs/applications/editors/jetbrains/readme.md
index 6b9d19df30fd,8908d0b29633..b863bcf48288
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@@ -19,14 -19,10 +19,14 @@@ To test the build process of every IDE 
   - This will update binary IDEs and plugins, and automatically commit them
   - Source builds need a bit more effort, as they **aren't automated at the moment**:
     - Find the build of the stable release you want to target (usually different for pycharm and idea, should have three components)
 -   - I find this at https://jetbrains.com/updates/updates.xml (search for `product name="`, then `fullNumber`)
 +   - Build number is avaliable on JetBrains website:
 +     - IDEA: https://www.jetbrains.com/idea/download/other.html
 +     - PyCharm: https://www.jetbrains.com/pycharm/download/other.html
-    - Update the `buildVer` field in source/default.nix
+    - Update the `version` & `buildNumber` fields in source/default.nix
     - Empty the `ideaHash`, `androidHash`, `jpsHash` and `restarterHash` (only `ideaHash` and `restarterHash` changes on a regular basis) fields and try to build to get the new hashes
 -   - Run `nix build .#jetbrains.(idea/pycharm)-community-src.src.src`, then `./source/build_maven.py source/idea_maven_artefacts.json result/`
 +   - Run these commands respectively:
 +     - `nix build .#jetbrains.idea-community-src.src.src && ./source/build_maven.py source/idea_maven_artefacts.json result/` for IDEA
 +     - `nix build .#jetbrains.pycharm-community-src.src.src && ./source/build_maven.py source/pycharm_maven_artefacts.json result/` for PyCharm
     - Update `source/brokenPlugins.json` (from https://plugins.jetbrains.com/files/brokenPlugins.json)
     - Do a test build
     - If it succeeds, make a PR/merge
diff --cc pkgs/applications/editors/jetbrains/source/build.nix
index 1ea2e9b3104c,2b9d1d046fa0..41550a6303a9
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@@ -230,25 -217,21 +231,25 @@@ stdenvNoCC.mkDerivation rec 
      cp ${fsnotifier}/bin/fsnotifier bin/linux/amd64/fsnotifier
      cp ${libdbm}/lib/libdbm.so bin/linux/amd64/libdbm.so
  
 -    sed \
 -      -e 's|JPS_PLUGIN_CLASSPATH_HERE|${kotlin-jps-plugin-classpath}|' \
 -      -e 's|KOTLIN_PATH_HERE|${kotlin}|' \
 -      -i platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt
 -    sed \
 -      -e 's|JDK_PATH_HERE|${jbr}/lib/openjdk|' \
 -      -i platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt
 -    sed \
 -      -e 's|BROKEN_PLUGINS_HERE|${./brokenPlugins.json}|' \
 -      -i platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt
 -    sed \
 -      -e 's|MAVEN_REPO_HERE|${mvnRepo}/.m2/repository/|' \
 -      -e 's|MAVEN_PATH_HERE|${maven}/maven|' \
 -      -i build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt
 +    substituteInPlace \
 +      platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
 +      --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}' \
 +      --replace-fail 'KOTLIN_PATH_HERE' '${kotlin}'
 +    substituteInPlace \
 +      platform/build-scripts/downloader/src/org/jetbrains/intellij/build/dependencies/JdkDownloader.kt \
 +      --replace-fail 'JDK_PATH_HERE' '${jbr}/lib/openjdk'
 +    substituteInPlace \
 +      platform/build-scripts/src/org/jetbrains/intellij/build/impl/brokenPlugins.kt \
 +      --replace-fail 'BROKEN_PLUGINS_HERE' '${./brokenPlugins.json}'
 +    substituteInPlace \
 +      platform/build-scripts/src/org/jetbrains/intellij/build/impl/LinuxDistributionBuilder.kt \
 +      --replace-fail 'XPLAT_LAUNCHER_PREBUILT_PATH_HERE' '${xplat-launcher}'
 +    substituteInPlace \
 +      build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt \
 +      --replace-fail 'MAVEN_REPO_HERE' '${mvnRepo}/.m2/repository/' \
 +      --replace-fail 'MAVEN_PATH_HERE' '${maven}/maven'
 +
-     echo '${buildVer}.SNAPSHOT' > build.txt
+     echo '${buildNumber}.SNAPSHOT' > build.txt
    '';
  
    configurePhase = ''
diff --cc pkgs/applications/editors/jetbrains/source/default.nix
index 528e370ea270,7c7b7c81f7c8..1e277779eed3
--- a/pkgs/applications/editors/jetbrains/source/default.nix
+++ b/pkgs/applications/editors/jetbrains/source/default.nix
@@@ -3,21 -3,23 +3,23 @@@
  
  {
    idea-community = callPackage ./build.nix {
-     buildVer = "243.22562.145";
 -    version = "2024.1.3";
 -    buildNumber = "241.17890.1";
++    version = "2024.3.1";
++    buildNumber = "243.22562.145";
      buildType = "idea";
 -    ideaHash = "sha256-jWFnewxRkriSmV6CgGX1r//uaErMINfx3Z+JpkE34jk=";
 -    androidHash = "sha256-hX2YdRYNRg0guskNiYfxdl9osgZojRen82IhgA6G0Eo=";
 -    jpsHash = "sha256-Abr7L1FyqzRoUSDtsJs3cTEdkhORY5DzsQnOo5irVRI=";
 -    restarterHash = "sha256-XdjyuJUQMvhC0fl6sMj0sRWlqgUb3ZgBmKKXcD3egkk=";
 +    ideaHash = "sha256-So55gxse7TU05F2c1pe/2BPjZ6xNlCi0Lhaxm+45w/M=";
 +    androidHash = "sha256-2ZLTh3mwrIWOqn1UHqAVibG5JvfvxinqDna/EGxd0Ds=";
 +    jpsHash = "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=";
 +    restarterHash = "sha256-m6HK4kxtAlN6EaszI/xpkVYDaY8W3Qn9FGWgvaW/UYI=";
      mvnDeps = ./idea_maven_artefacts.json;
    };
    pycharm-community = callPackage ./build.nix {
-     buildVer = "243.21565.199";
 -    version = "2024.1.3";
 -    buildNumber = "241.17890.14";
++    version = "2024.3";
++    buildNumber = "243.21565.199";
      buildType = "pycharm";
 -    ideaHash = "sha256-tTB91/RHEWP/ZILPNFAbolVBLvgjLXTdD/uF/pdJ22Y=";
 -    androidHash = "sha256-hX2YdRYNRg0guskNiYfxdl9osgZojRen82IhgA6G0Eo=";
 -    jpsHash = "sha256-Abr7L1FyqzRoUSDtsJs3cTEdkhORY5DzsQnOo5irVRI=";
 -    restarterHash = "sha256-TbTIz9pc5wqL54TAMRoQ/9Ax/qsDp+r+h5jn2ub0hes=";
 -    mvnDeps = ./idea_maven_artefacts.json;
 +    ideaHash = "sha256-NohKF30k3aSYgDUPKrhE2CZmjzT8TK0zw++0Low1OfM=";
 +    androidHash = "sha256-H1JegxX6sj7XG0EdZhtzL92GupCCoIq4akgK9t06nXM=";
 +    jpsHash = "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=";
 +    restarterHash = "sha256-CnTYpYx6SoT6XaS79cm0QpIijIiPKpFh4LfiPJkByXA=";
 +    mvnDeps = ./pycharm_maven_artefacts.json;
    };
  }
```
_(Apologies for the conflict, and thanks for your efforts updating!)_
