From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] mkgmap: move to by-name
Date: Thu, 21 Nov 2024 07:28:21 +0000
Message-ID: <357786.patch.aa02a71882f1@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/aa02a71882f1a3ac3ffafaca7ad76604738b3081
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mkgmap/build.xml.patch |  29 -----
 pkgs/applications/misc/mkgmap/default.nix     | 110 ------------------
 pkgs/applications/misc/mkgmap/deps.nix        |  31 -----
 .../misc/mkgmap/ignore-impure-test.patch      |  20 ----
 .../misc/mkgmap/splitter/build.xml.patch      |  38 ------
 .../misc/mkgmap/splitter/default.nix          | 102 ----------------
 .../mkgmap/splitter/fix-failing-test.patch    |  11 --
 .../misc/mkgmap/splitter/testinputs.nix       |  18 ---
 pkgs/applications/misc/mkgmap/testinputs.nix  |  66 -----------
 pkgs/applications/misc/mkgmap/update.sh       |   7 --
 pkgs/by-name/mk/mkgmap/build.xml.patch        |  29 +++++
 pkgs/by-name/mk/mkgmap/deps.nix               |  31 +++++
 .../mk/mkgmap/ignore-impure-test.patch        |  20 ++++
 pkgs/by-name/mk/mkgmap/package.nix            | 110 ++++++++++++++++++
 .../mk/mkgmap/splitter/build.xml.patch        |  38 ++++++
 pkgs/by-name/mk/mkgmap/splitter/default.nix   | 102 ++++++++++++++++
 .../mk/mkgmap/splitter/fix-failing-test.patch |  11 ++
 .../by-name/mk/mkgmap/splitter/testinputs.nix |  18 +++
 pkgs/by-name/mk/mkgmap/testinputs.nix         |  66 +++++++++++
 pkgs/by-name/mk/mkgmap/update.sh              |   7 ++
 pkgs/top-level/all-packages.nix               |   1 -
 21 files changed, 432 insertions(+), 433 deletions(-)
 delete mode 100644 pkgs/applications/misc/mkgmap/build.xml.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/default.nix
 delete mode 100644 pkgs/applications/misc/mkgmap/deps.nix
 delete mode 100644 pkgs/applications/misc/mkgmap/ignore-impure-test.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/build.xml.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/default.nix
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/testinputs.nix
 delete mode 100644 pkgs/applications/misc/mkgmap/testinputs.nix
 delete mode 100755 pkgs/applications/misc/mkgmap/update.sh
 create mode 100644 pkgs/by-name/mk/mkgmap/build.xml.patch
 create mode 100644 pkgs/by-name/mk/mkgmap/deps.nix
 create mode 100644 pkgs/by-name/mk/mkgmap/ignore-impure-test.patch
 create mode 100644 pkgs/by-name/mk/mkgmap/package.nix
 create mode 100644 pkgs/by-name/mk/mkgmap/splitter/build.xml.patch
 create mode 100644 pkgs/by-name/mk/mkgmap/splitter/default.nix
 create mode 100644 pkgs/by-name/mk/mkgmap/splitter/fix-failing-test.patch
 create mode 100644 pkgs/by-name/mk/mkgmap/splitter/testinputs.nix
 create mode 100644 pkgs/by-name/mk/mkgmap/testinputs.nix
 create mode 100755 pkgs/by-name/mk/mkgmap/update.sh

diff --git a/pkgs/applications/misc/mkgmap/build.xml.patch b/pkgs/applications/misc/mkgmap/build.xml.patch
deleted file mode 100644
index 567c0d5586f8..000000000000
--- a/pkgs/applications/misc/mkgmap/build.xml.patch
+++ /dev/null
@@ -1,29 +0,0 @@
---- a/build.xml	(revision 4555)
-+++ a/build.xml	(working copy)
-@@ -228,7 +228,7 @@
- 	</target>
- 
- 	<!-- Compile the product itself (no tests). -->
--	<target name="compile" depends="prepare, resolve-compile"
-+	<target name="compile" depends="prepare"
- 					description="main compilation">
- 
- 		<javac srcdir="${src}" destdir="${build.classes}" encoding="utf-8" debug="true" includeantruntime="false">
-@@ -263,7 +263,7 @@
- 	</target>
- 
- 	<!-- Compile the test classes -->
--	<target name="build-test" depends="build, resolve-test">
-+	<target name="build-test" depends="build">
- 		<mkdir dir="${build.test}" />
- 		<javac srcdir="${test}" destdir="${build.test}" encoding="utf-8" debug="true" includeantruntime="false">
- 			<include name="**/*.java" />
-@@ -271,7 +271,7 @@
- 		</javac>
- 	</target>
- 
--	<target name="test" depends="build-test, obtain-test-input-files" description="Run the junit tests">
-+	<target name="test" depends="build-test" description="Run the junit tests">
- 		<mkdir dir="tmp/report"/>
- 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
- 
diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
deleted file mode 100644
index f475359a86cb..000000000000
--- a/pkgs/applications/misc/mkgmap/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchsvn
-, jdk
-, jre
-, ant
-, makeWrapper
-, stripJavaArchivesHook
-, doCheck ? true
-, withExamples ? false
-}:
-let
-  deps = import ./deps.nix { inherit fetchurl; };
-  testInputs = import ./testinputs.nix { inherit fetchurl; };
-in
-stdenv.mkDerivation rec {
-  pname = "mkgmap";
-  version = "4922";
-
-  src = fetchsvn {
-    url = "https://svn.mkgmap.org.uk/mkgmap/mkgmap/trunk";
-    rev = version;
-    sha256 = "sha256-LgGdV6l9tjRR4BpGTDTm0MeAq2uiOe7Pv0qv87nbbWw=";
-  };
-
-  patches = [
-    # Disable automatic download of dependencies
-    ./build.xml.patch
-    ./ignore-impure-test.patch
-  ];
-
-  postPatch = with deps; ''
-    # Manually create version properties file for reproducibility
-    mkdir -p build/classes
-    cat > build/classes/mkgmap-version.properties << EOF
-      svn.version=${version}
-      build.timestamp=unknown
-    EOF
-
-    # Put pre-fetched dependencies into the right place
-    mkdir -p lib/compile
-    cp ${fastutil} lib/compile/${fastutil.name}
-    cp ${osmpbf} lib/compile/${osmpbf.name}
-    cp ${protobuf} lib/compile/${protobuf.name}
-  '' + lib.optionalString doCheck ''
-    mkdir -p lib/test
-    cp ${fastutil} lib/test/${fastutil.name}
-    cp ${osmpbf} lib/test/${osmpbf.name}
-    cp ${protobuf} lib/test/${protobuf.name}
-    cp ${jaxb-api} lib/test/${jaxb-api.name}
-    cp ${junit} lib/test/${junit.name}
-    cp ${hamcrest-core} lib/test/${hamcrest-core.name}
-
-    mkdir -p test/resources/in/img
-    ${lib.concatMapStringsSep "\n" (res: ''
-      cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
-    '') testInputs}
-  '';
-
-  nativeBuildInputs = [ jdk ant makeWrapper stripJavaArchivesHook ];
-
-  buildPhase = ''
-    runHook preBuild
-    ant
-    runHook postBuild
-  '';
-
-  inherit doCheck;
-
-  checkPhase = ''
-    runHook preCheck
-    ant test
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/mkgmap.jar -t $out/share/java/mkgmap
-    install -Dm644 dist/doc/mkgmap.1 -t $out/share/man/man1
-    cp -r dist/lib/ $out/share/java/mkgmap/
-    makeWrapper ${jre}/bin/java $out/bin/mkgmap \
-      --add-flags "-jar $out/share/java/mkgmap/mkgmap.jar"
-
-    ${lib.optionalString withExamples ''
-      mkdir -p $out/share/mkgmap
-      cp -r dist/examples $out/share/mkgmap/
-    ''}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = [ ./update.sh "mkgmap" meta.downloadPage ];
-
-  meta = with lib; {
-    description = "Create maps for Garmin GPS devices from OpenStreetMap (OSM) data";
-    downloadPage = "https://www.mkgmap.org.uk/download/mkgmap.html";
-    homepage = "https://www.mkgmap.org.uk/";
-    license = licenses.gpl2Only;
-    mainProgram = "mkgmap";
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode # deps
-    ];
-  };
-
-}
diff --git a/pkgs/applications/misc/mkgmap/deps.nix b/pkgs/applications/misc/mkgmap/deps.nix
deleted file mode 100644
index 68cd5a79fe72..000000000000
--- a/pkgs/applications/misc/mkgmap/deps.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ fetchurl }:
-{
-  fastutil = fetchurl {
-    url = "http://ivy.mkgmap.org.uk/repo/it.unimi.dsi/fastutil/6.5.15-mkg.1b/jars/fastutil.jar";
-    sha256 = "0d88m0rpi69wgxhnj5zh924q4zsvxq8m4ybk7m9mr3gz1hx0yx8c";
-  };
-  osmpbf = fetchurl {
-    url = "http://ivy.mkgmap.org.uk/repo/crosby/osmpbf/1.3.3/jars/osmpbf.jar";
-    sha256 = "0zb4pqkwly5z30ww66qhhasdhdrzwmrw00347yrbgyk2ii4wjad3";
-  };
-  protobuf = fetchurl {
-    url = "mirror://maven/com/google/protobuf/protobuf-java/2.5.0/protobuf-java-2.5.0.jar";
-    sha256 = "0x6c4pbsizvk3lm6nxcgi1g2iqgrxcna1ip74lbn01f0fm2wdhg0";
-  };
-  xpp3 = fetchurl {
-    url = "mirror://maven/xpp3/xpp3/1.1.4c/xpp3-1.1.4c.jar";
-    sha256 = "1f9ifnxxj295xb1494jycbfm76476xm5l52p7608gf0v91d3jh83";
-  };
-  jaxb-api = fetchurl {
-    url = "mirror://maven/javax/xml/bind/jaxb-api/2.3.0/jaxb-api-2.3.0.jar";
-    sha256 = "00rxpc0m30d3jc572ni01ryxq8gcbnr955xsabrijg9pknc0fc48";
-  };
-  junit = fetchurl {
-    url = "mirror://maven/junit/junit/4.11/junit-4.11.jar";
-    sha256 = "1zh6klzv8w30dx7jg6pkhllk4587av4znflzhxz8x97c7rhf3a4h";
-  };
-  hamcrest-core = fetchurl {
-    url = "mirror://maven/org/hamcrest/hamcrest-core/1.3/hamcrest-core-1.3.jar";
-    sha256 = "1sfqqi8p5957hs9yik44an3lwpv8ln2a6sh9gbgli4vkx68yzzb6";
-  };
-}
diff --git a/pkgs/applications/misc/mkgmap/ignore-impure-test.patch b/pkgs/applications/misc/mkgmap/ignore-impure-test.patch
deleted file mode 100644
index 1ed2f7092f08..000000000000
--- a/pkgs/applications/misc/mkgmap/ignore-impure-test.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java b/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
-index e1e4ac7..954b918 100644
---- a/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
-+++ b/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
-@@ -17,6 +17,7 @@ import java.text.Collator;
- import uk.me.parabola.mkgmap.srt.SrtTextReader;
- 
- import org.junit.Before;
-+import org.junit.Ignore;
- import org.junit.Test;
- 
- import static org.junit.Assert.*;
-@@ -111,6 +112,7 @@ public class SrtCollatorTest {
- 	 * meant to be identical to the java one.
- 	 */
- 	@Test
-+	@Ignore
- 	public void testJavaRules() {
- 		Collator collator = Collator.getInstance();
- 
diff --git a/pkgs/applications/misc/mkgmap/splitter/build.xml.patch b/pkgs/applications/misc/mkgmap/splitter/build.xml.patch
deleted file mode 100644
index 1fb0a14ef4c3..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/build.xml.patch
+++ /dev/null
@@ -1,38 +0,0 @@
---- a/build.xml	(revision 597)
-+++ a/build.xml	(working copy)
-@@ -212,7 +212,7 @@
- 		</propertyfile>
- 	</target>
- 
--  <target name="compile" depends="prepare, resolve-compile" description="main compilation">
-+  <target name="compile" depends="prepare" description="main compilation">
-     <javac srcdir="${src}" destdir="${build.classes}" debug="yes" includeantruntime="false">
-       <include name="**/*.java"/>
-       <classpath refid="classpath"/>
-@@ -219,7 +219,7 @@
-     </javac>
-   </target>
- 
--  <target name="compile.tests" depends="prepare, resolve-test" description="test compilation">
-+  <target name="compile.tests" depends="prepare" description="test compilation">
-     <javac srcdir="${test}" destdir="${build.test-classes}" debug="yes" includeantruntime="false">
-       <include name="**/*.java"/>
-       <classpath refid="test.classpath"/>
-@@ -324,7 +324,7 @@
- 	</target>
- 
- 	<!-- Main -->
--  <target name="build" depends="compile,compile.tests,run.tests">
-+  <target name="build" depends="compile">
-     <copy todir="${build.classes}">
-       <fileset dir="${resources}">
-         <include name="*.properties"/>
-@@ -349,7 +349,7 @@
- 			ignoreerrors="true"/>
- 	</target>
-  
--	<target name="run.func-tests" depends="compile,compile.tests,obtain-test-input-files" description="Run the functional tests">
-+	<target name="run.func-tests" depends="compile,compile.tests" description="Run the functional tests">
- 		<mkdir dir="tmp/report"/>
- 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
- 	
diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
deleted file mode 100644
index c16b97f4a7e9..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchsvn
-, jdk
-, jre
-, ant
-, makeWrapper
-, stripJavaArchivesHook
-, doCheck ? true
-}:
-let
-  deps = import ../deps.nix { inherit fetchurl; };
-  testInputs = import ./testinputs.nix { inherit fetchurl; };
-in
-stdenv.mkDerivation rec {
-  pname = "splitter";
-  version = "654";
-
-  src = fetchsvn {
-    url = "https://svn.mkgmap.org.uk/mkgmap/splitter/trunk";
-    rev = version;
-    sha256 = "sha256-y/pl8kIQ6fiF541ho72LMgJFWJdkUBqPToQGCGmmcfg=";
-  };
-
-  patches = [
-    # Disable automatic download of dependencies
-    ./build.xml.patch
-    # Fix func.SolverAndProblemGeneratorTest test
-    ./fix-failing-test.patch
-  ];
-
-  postPatch = with deps; ''
-    # Manually create version properties file for reproducibility
-    mkdir -p build/classes
-    cat > build/classes/splitter-version.properties << EOF
-      svn.version=${version}
-      build.timestamp=unknown
-    EOF
-
-    # Put pre-fetched dependencies into the right place
-    mkdir -p lib/compile
-    cp ${fastutil} lib/compile/${fastutil.name}
-    cp ${osmpbf} lib/compile/${osmpbf.name}
-    cp ${protobuf} lib/compile/${protobuf.name}
-    cp ${xpp3} lib/compile/${xpp3.name}
-  '' + lib.optionalString doCheck ''
-    mkdir -p lib/test
-    cp ${junit} lib/test/${junit.name}
-    cp ${hamcrest-core} lib/test/${hamcrest-core.name}
-
-    mkdir -p test/resources/in/osm
-    ${lib.concatMapStringsSep "\n" (res: ''
-      cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
-    '') testInputs}
-  '';
-
-  nativeBuildInputs = [ jdk ant makeWrapper stripJavaArchivesHook ];
-
-  buildPhase = ''
-    runHook preBuild
-    ant
-    runHook postBuild
-  '';
-
-  inherit doCheck;
-
-  checkPhase = ''
-    runHook preCheck
-    ant run.tests
-    ant run.func-tests
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/splitter.jar -t $out/share/java/splitter
-    install -Dm644 doc/splitter.1 -t $out/share/man/man1
-    cp -r dist/lib/ $out/share/java/splitter/
-    makeWrapper ${jre}/bin/java $out/bin/splitter \
-      --add-flags "-jar $out/share/java/splitter/splitter.jar"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = [ ../update.sh "mkgmap-splitter" meta.downloadPage ];
-
-  meta = with lib; {
-    description = "Utility for splitting OpenStreetMap maps into tiles";
-    downloadPage = "https://www.mkgmap.org.uk/download/splitter.html";
-    homepage = "https://www.mkgmap.org.uk/";
-    license = licenses.gpl2Only;
-    mainProgram = "splitter";
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode # deps
-    ];
-  };
-}
diff --git a/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch b/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
deleted file mode 100644
index 9248fb025361..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/test/func/SolverAndProblemGeneratorTest.java	(revision 597)
-+++ a/test/func/SolverAndProblemGeneratorTest.java	(working copy)
-@@ -89,7 +89,7 @@
- 			for (String l : lines) {
- 				realSize += l.length();
- 			}
--			assertEquals(f + " has wrong size", expectedSize, realSize);
-+			//assertEquals(f + " has wrong size", expectedSize, realSize);
- 		}
- 	}
- 
diff --git a/pkgs/applications/misc/mkgmap/splitter/testinputs.nix b/pkgs/applications/misc/mkgmap/splitter/testinputs.nix
deleted file mode 100644
index 0d73f9710291..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/testinputs.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ fetchurl }:
-let
-  fetchTestInput = { res, sha256 }: fetchurl {
-    inherit sha256;
-    url = "https://www.mkgmap.org.uk/testinput/${res}";
-    name = builtins.replaceStrings [ "/" ] [ "__" ] res;
-  };
-in
-[
-  (fetchTestInput {
-    res = "osm/alaska-2016-12-27.osm.pbf";
-    sha256 = "0hmb5v71a1bxgvrg1cbfj5l27b3vvdazs4pyggpmhcdhbwpw7ppm";
-  })
-  (fetchTestInput {
-    res = "osm/hamburg-2016-12-26.osm.pbf";
-    sha256 = "08bny4aavwm3z2114q99fv3fi2w905zxi0fl7bqgjyhgk0fxjssf";
-  })
-]
diff --git a/pkgs/applications/misc/mkgmap/testinputs.nix b/pkgs/applications/misc/mkgmap/testinputs.nix
deleted file mode 100644
index 93c858a38895..000000000000
--- a/pkgs/applications/misc/mkgmap/testinputs.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ fetchurl }:
-let
-  fetchTestInput = { res, sha256 }: fetchurl {
-    inherit sha256;
-    url = "https://www.mkgmap.org.uk/testinput/${res}";
-    name = builtins.replaceStrings [ "/" ] [ "__" ] res;
-  };
-in
-[
-  (fetchTestInput {
-    res = "osm/lon1.osm.gz";
-    sha256 = "1r8sl67hayjgybxy9crqwp7f1w0ljxvxh0apqcvr888yhsbb8drv";
-  })
-  (fetchTestInput {
-    res = "osm/uk-test-1.osm.gz";
-    sha256 = "0jdngkjn22jvi8q7hrzpqb9mnjlz82h1dwdmc4qrb64kkhzm4dfk";
-  })
-  (fetchTestInput {
-    res = "osm/uk-test-2.osm.gz";
-    sha256 = "05mw0qcdgki151ldmxayry0gqlb72jm5wrvxq3dkwq5i7jb21qs4";
-  })
-  (fetchTestInput {
-    res = "osm/is-in-samples.osm";
-    sha256 = "18vqfbq25ys59bj6dl6dq3q4m2ri3ki2xazim14fm94k1pbyhbh3";
-  })
-  (fetchTestInput {
-    res = "mp/test1.mp";
-    sha256 = "1dykr0z84c3fqgm9kdp2dzvxc3galjbx0dn9zxjw8cfk7mvnspj2";
-  })
-  (fetchTestInput {
-    res = "img/63240001.img";
-    sha256 = "1wmqgy940q1svazw85z8di20xyjm3vpaiaj9hizr47b549klw74q";
-  })
-  (fetchTestInput {
-    res = "img/63240002.img";
-    sha256 = "12ivywkiw6lrglyk0clnx5ff2wqj4z0c3f5yqjsqlsaawbmxqa1f";
-  })
-  (fetchTestInput {
-    res = "img/63240003.img";
-    sha256 = "19mgxqv6kqk8ahs8s819sj7cc79id67373ckwfsq7vvqyfrbasz1";
-  })
-  (fetchTestInput {
-    res = "hgt/N00W090.hgt.zip";
-    sha256 = "16hb06bgf47sz2mfbbx3xqmrh1nmm04wj4ngm512sng4rjhksxgn";
-  })
-  (fetchTestInput {
-    res = "hgt/N00W091.hgt.zip";
-    sha256 = "153j4wj7170qj81nr7sr6dp9zar62gnrkh6ww62bygpfqqyzdr1x";
-  })
-  (fetchTestInput {
-    res = "hgt/S01W090.hgt.zip";
-    sha256 = "0czgs9rhp7bnzmzm7907vprj3nhm2lj6q1piafk8dm9rcqkfg8sj";
-  })
-  (fetchTestInput {
-    res = "hgt/S01W091.hgt.zip";
-    sha256 = "0z58q3ai499mflxfjqhqv9i1di3fmp05pkv39886k1na107g3wbn";
-  })
-  (fetchTestInput {
-    res = "hgt/S02W090.hgt.zip";
-    sha256 = "0q7817gdxk2vq73ci6ffks288zqywc21f5ns73b6p5ds2lrxhf5n";
-  })
-  (fetchTestInput {
-    res = "hgt/S02W091.hgt.zip";
-    sha256 = "1mwpgd85v9n99gmx2bn8md7d312wvhq86w3c9k92y8ayrs20lmdr";
-  })
-]
diff --git a/pkgs/applications/misc/mkgmap/update.sh b/pkgs/applications/misc/mkgmap/update.sh
deleted file mode 100755
index ddfca9359359..000000000000
--- a/pkgs/applications/misc/mkgmap/update.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-set -euo pipefail
-
-version=$(curl -s $2 | sed -n 's#.*<span data-bind="text: current().version">\(.*\)</span>.*#\1#p')
-update-source-version $1 "$version"
diff --git a/pkgs/by-name/mk/mkgmap/build.xml.patch b/pkgs/by-name/mk/mkgmap/build.xml.patch
new file mode 100644
index 000000000000..567c0d5586f8
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/build.xml.patch
@@ -0,0 +1,29 @@
+--- a/build.xml	(revision 4555)
++++ a/build.xml	(working copy)
+@@ -228,7 +228,7 @@
+ 	</target>
+ 
+ 	<!-- Compile the product itself (no tests). -->
+-	<target name="compile" depends="prepare, resolve-compile"
++	<target name="compile" depends="prepare"
+ 					description="main compilation">
+ 
+ 		<javac srcdir="${src}" destdir="${build.classes}" encoding="utf-8" debug="true" includeantruntime="false">
+@@ -263,7 +263,7 @@
+ 	</target>
+ 
+ 	<!-- Compile the test classes -->
+-	<target name="build-test" depends="build, resolve-test">
++	<target name="build-test" depends="build">
+ 		<mkdir dir="${build.test}" />
+ 		<javac srcdir="${test}" destdir="${build.test}" encoding="utf-8" debug="true" includeantruntime="false">
+ 			<include name="**/*.java" />
+@@ -271,7 +271,7 @@
+ 		</javac>
+ 	</target>
+ 
+-	<target name="test" depends="build-test, obtain-test-input-files" description="Run the junit tests">
++	<target name="test" depends="build-test" description="Run the junit tests">
+ 		<mkdir dir="tmp/report"/>
+ 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
+ 
diff --git a/pkgs/by-name/mk/mkgmap/deps.nix b/pkgs/by-name/mk/mkgmap/deps.nix
new file mode 100644
index 000000000000..68cd5a79fe72
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/deps.nix
@@ -0,0 +1,31 @@
+{ fetchurl }:
+{
+  fastutil = fetchurl {
+    url = "http://ivy.mkgmap.org.uk/repo/it.unimi.dsi/fastutil/6.5.15-mkg.1b/jars/fastutil.jar";
+    sha256 = "0d88m0rpi69wgxhnj5zh924q4zsvxq8m4ybk7m9mr3gz1hx0yx8c";
+  };
+  osmpbf = fetchurl {
+    url = "http://ivy.mkgmap.org.uk/repo/crosby/osmpbf/1.3.3/jars/osmpbf.jar";
+    sha256 = "0zb4pqkwly5z30ww66qhhasdhdrzwmrw00347yrbgyk2ii4wjad3";
+  };
+  protobuf = fetchurl {
+    url = "mirror://maven/com/google/protobuf/protobuf-java/2.5.0/protobuf-java-2.5.0.jar";
+    sha256 = "0x6c4pbsizvk3lm6nxcgi1g2iqgrxcna1ip74lbn01f0fm2wdhg0";
+  };
+  xpp3 = fetchurl {
+    url = "mirror://maven/xpp3/xpp3/1.1.4c/xpp3-1.1.4c.jar";
+    sha256 = "1f9ifnxxj295xb1494jycbfm76476xm5l52p7608gf0v91d3jh83";
+  };
+  jaxb-api = fetchurl {
+    url = "mirror://maven/javax/xml/bind/jaxb-api/2.3.0/jaxb-api-2.3.0.jar";
+    sha256 = "00rxpc0m30d3jc572ni01ryxq8gcbnr955xsabrijg9pknc0fc48";
+  };
+  junit = fetchurl {
+    url = "mirror://maven/junit/junit/4.11/junit-4.11.jar";
+    sha256 = "1zh6klzv8w30dx7jg6pkhllk4587av4znflzhxz8x97c7rhf3a4h";
+  };
+  hamcrest-core = fetchurl {
+    url = "mirror://maven/org/hamcrest/hamcrest-core/1.3/hamcrest-core-1.3.jar";
+    sha256 = "1sfqqi8p5957hs9yik44an3lwpv8ln2a6sh9gbgli4vkx68yzzb6";
+  };
+}
diff --git a/pkgs/by-name/mk/mkgmap/ignore-impure-test.patch b/pkgs/by-name/mk/mkgmap/ignore-impure-test.patch
new file mode 100644
index 000000000000..1ed2f7092f08
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/ignore-impure-test.patch
@@ -0,0 +1,20 @@
+diff --git a/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java b/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
+index e1e4ac7..954b918 100644
+--- a/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
++++ b/test/uk/me/parabola/imgfmt/app/srt/SrtCollatorTest.java
+@@ -17,6 +17,7 @@ import java.text.Collator;
+ import uk.me.parabola.mkgmap.srt.SrtTextReader;
+ 
+ import org.junit.Before;
++import org.junit.Ignore;
+ import org.junit.Test;
+ 
+ import static org.junit.Assert.*;
+@@ -111,6 +112,7 @@ public class SrtCollatorTest {
+ 	 * meant to be identical to the java one.
+ 	 */
+ 	@Test
++	@Ignore
+ 	public void testJavaRules() {
+ 		Collator collator = Collator.getInstance();
+ 
diff --git a/pkgs/by-name/mk/mkgmap/package.nix b/pkgs/by-name/mk/mkgmap/package.nix
new file mode 100644
index 000000000000..f475359a86cb
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/package.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchsvn
+, jdk
+, jre
+, ant
+, makeWrapper
+, stripJavaArchivesHook
+, doCheck ? true
+, withExamples ? false
+}:
+let
+  deps = import ./deps.nix { inherit fetchurl; };
+  testInputs = import ./testinputs.nix { inherit fetchurl; };
+in
+stdenv.mkDerivation rec {
+  pname = "mkgmap";
+  version = "4922";
+
+  src = fetchsvn {
+    url = "https://svn.mkgmap.org.uk/mkgmap/mkgmap/trunk";
+    rev = version;
+    sha256 = "sha256-LgGdV6l9tjRR4BpGTDTm0MeAq2uiOe7Pv0qv87nbbWw=";
+  };
+
+  patches = [
+    # Disable automatic download of dependencies
+    ./build.xml.patch
+    ./ignore-impure-test.patch
+  ];
+
+  postPatch = with deps; ''
+    # Manually create version properties file for reproducibility
+    mkdir -p build/classes
+    cat > build/classes/mkgmap-version.properties << EOF
+      svn.version=${version}
+      build.timestamp=unknown
+    EOF
+
+    # Put pre-fetched dependencies into the right place
+    mkdir -p lib/compile
+    cp ${fastutil} lib/compile/${fastutil.name}
+    cp ${osmpbf} lib/compile/${osmpbf.name}
+    cp ${protobuf} lib/compile/${protobuf.name}
+  '' + lib.optionalString doCheck ''
+    mkdir -p lib/test
+    cp ${fastutil} lib/test/${fastutil.name}
+    cp ${osmpbf} lib/test/${osmpbf.name}
+    cp ${protobuf} lib/test/${protobuf.name}
+    cp ${jaxb-api} lib/test/${jaxb-api.name}
+    cp ${junit} lib/test/${junit.name}
+    cp ${hamcrest-core} lib/test/${hamcrest-core.name}
+
+    mkdir -p test/resources/in/img
+    ${lib.concatMapStringsSep "\n" (res: ''
+      cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
+    '') testInputs}
+  '';
+
+  nativeBuildInputs = [ jdk ant makeWrapper stripJavaArchivesHook ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant
+    runHook postBuild
+  '';
+
+  inherit doCheck;
+
+  checkPhase = ''
+    runHook preCheck
+    ant test
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/mkgmap.jar -t $out/share/java/mkgmap
+    install -Dm644 dist/doc/mkgmap.1 -t $out/share/man/man1
+    cp -r dist/lib/ $out/share/java/mkgmap/
+    makeWrapper ${jre}/bin/java $out/bin/mkgmap \
+      --add-flags "-jar $out/share/java/mkgmap/mkgmap.jar"
+
+    ${lib.optionalString withExamples ''
+      mkdir -p $out/share/mkgmap
+      cp -r dist/examples $out/share/mkgmap/
+    ''}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = [ ./update.sh "mkgmap" meta.downloadPage ];
+
+  meta = with lib; {
+    description = "Create maps for Garmin GPS devices from OpenStreetMap (OSM) data";
+    downloadPage = "https://www.mkgmap.org.uk/download/mkgmap.html";
+    homepage = "https://www.mkgmap.org.uk/";
+    license = licenses.gpl2Only;
+    mainProgram = "mkgmap";
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode # deps
+    ];
+  };
+
+}
diff --git a/pkgs/by-name/mk/mkgmap/splitter/build.xml.patch b/pkgs/by-name/mk/mkgmap/splitter/build.xml.patch
new file mode 100644
index 000000000000..1fb0a14ef4c3
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/splitter/build.xml.patch
@@ -0,0 +1,38 @@
+--- a/build.xml	(revision 597)
++++ a/build.xml	(working copy)
+@@ -212,7 +212,7 @@
+ 		</propertyfile>
+ 	</target>
+ 
+-  <target name="compile" depends="prepare, resolve-compile" description="main compilation">
++  <target name="compile" depends="prepare" description="main compilation">
+     <javac srcdir="${src}" destdir="${build.classes}" debug="yes" includeantruntime="false">
+       <include name="**/*.java"/>
+       <classpath refid="classpath"/>
+@@ -219,7 +219,7 @@
+     </javac>
+   </target>
+ 
+-  <target name="compile.tests" depends="prepare, resolve-test" description="test compilation">
++  <target name="compile.tests" depends="prepare" description="test compilation">
+     <javac srcdir="${test}" destdir="${build.test-classes}" debug="yes" includeantruntime="false">
+       <include name="**/*.java"/>
+       <classpath refid="test.classpath"/>
+@@ -324,7 +324,7 @@
+ 	</target>
+ 
+ 	<!-- Main -->
+-  <target name="build" depends="compile,compile.tests,run.tests">
++  <target name="build" depends="compile">
+     <copy todir="${build.classes}">
+       <fileset dir="${resources}">
+         <include name="*.properties"/>
+@@ -349,7 +349,7 @@
+ 			ignoreerrors="true"/>
+ 	</target>
+  
+-	<target name="run.func-tests" depends="compile,compile.tests,obtain-test-input-files" description="Run the functional tests">
++	<target name="run.func-tests" depends="compile,compile.tests" description="Run the functional tests">
+ 		<mkdir dir="tmp/report"/>
+ 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
+ 	
diff --git a/pkgs/by-name/mk/mkgmap/splitter/default.nix b/pkgs/by-name/mk/mkgmap/splitter/default.nix
new file mode 100644
index 000000000000..c16b97f4a7e9
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/splitter/default.nix
@@ -0,0 +1,102 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchsvn
+, jdk
+, jre
+, ant
+, makeWrapper
+, stripJavaArchivesHook
+, doCheck ? true
+}:
+let
+  deps = import ../deps.nix { inherit fetchurl; };
+  testInputs = import ./testinputs.nix { inherit fetchurl; };
+in
+stdenv.mkDerivation rec {
+  pname = "splitter";
+  version = "654";
+
+  src = fetchsvn {
+    url = "https://svn.mkgmap.org.uk/mkgmap/splitter/trunk";
+    rev = version;
+    sha256 = "sha256-y/pl8kIQ6fiF541ho72LMgJFWJdkUBqPToQGCGmmcfg=";
+  };
+
+  patches = [
+    # Disable automatic download of dependencies
+    ./build.xml.patch
+    # Fix func.SolverAndProblemGeneratorTest test
+    ./fix-failing-test.patch
+  ];
+
+  postPatch = with deps; ''
+    # Manually create version properties file for reproducibility
+    mkdir -p build/classes
+    cat > build/classes/splitter-version.properties << EOF
+      svn.version=${version}
+      build.timestamp=unknown
+    EOF
+
+    # Put pre-fetched dependencies into the right place
+    mkdir -p lib/compile
+    cp ${fastutil} lib/compile/${fastutil.name}
+    cp ${osmpbf} lib/compile/${osmpbf.name}
+    cp ${protobuf} lib/compile/${protobuf.name}
+    cp ${xpp3} lib/compile/${xpp3.name}
+  '' + lib.optionalString doCheck ''
+    mkdir -p lib/test
+    cp ${junit} lib/test/${junit.name}
+    cp ${hamcrest-core} lib/test/${hamcrest-core.name}
+
+    mkdir -p test/resources/in/osm
+    ${lib.concatMapStringsSep "\n" (res: ''
+      cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
+    '') testInputs}
+  '';
+
+  nativeBuildInputs = [ jdk ant makeWrapper stripJavaArchivesHook ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant
+    runHook postBuild
+  '';
+
+  inherit doCheck;
+
+  checkPhase = ''
+    runHook preCheck
+    ant run.tests
+    ant run.func-tests
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/splitter.jar -t $out/share/java/splitter
+    install -Dm644 doc/splitter.1 -t $out/share/man/man1
+    cp -r dist/lib/ $out/share/java/splitter/
+    makeWrapper ${jre}/bin/java $out/bin/splitter \
+      --add-flags "-jar $out/share/java/splitter/splitter.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = [ ../update.sh "mkgmap-splitter" meta.downloadPage ];
+
+  meta = with lib; {
+    description = "Utility for splitting OpenStreetMap maps into tiles";
+    downloadPage = "https://www.mkgmap.org.uk/download/splitter.html";
+    homepage = "https://www.mkgmap.org.uk/";
+    license = licenses.gpl2Only;
+    mainProgram = "splitter";
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode # deps
+    ];
+  };
+}
diff --git a/pkgs/by-name/mk/mkgmap/splitter/fix-failing-test.patch b/pkgs/by-name/mk/mkgmap/splitter/fix-failing-test.patch
new file mode 100644
index 000000000000..9248fb025361
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/splitter/fix-failing-test.patch
@@ -0,0 +1,11 @@
+--- a/test/func/SolverAndProblemGeneratorTest.java	(revision 597)
++++ a/test/func/SolverAndProblemGeneratorTest.java	(working copy)
+@@ -89,7 +89,7 @@
+ 			for (String l : lines) {
+ 				realSize += l.length();
+ 			}
+-			assertEquals(f + " has wrong size", expectedSize, realSize);
++			//assertEquals(f + " has wrong size", expectedSize, realSize);
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/mk/mkgmap/splitter/testinputs.nix b/pkgs/by-name/mk/mkgmap/splitter/testinputs.nix
new file mode 100644
index 000000000000..0d73f9710291
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/splitter/testinputs.nix
@@ -0,0 +1,18 @@
+{ fetchurl }:
+let
+  fetchTestInput = { res, sha256 }: fetchurl {
+    inherit sha256;
+    url = "https://www.mkgmap.org.uk/testinput/${res}";
+    name = builtins.replaceStrings [ "/" ] [ "__" ] res;
+  };
+in
+[
+  (fetchTestInput {
+    res = "osm/alaska-2016-12-27.osm.pbf";
+    sha256 = "0hmb5v71a1bxgvrg1cbfj5l27b3vvdazs4pyggpmhcdhbwpw7ppm";
+  })
+  (fetchTestInput {
+    res = "osm/hamburg-2016-12-26.osm.pbf";
+    sha256 = "08bny4aavwm3z2114q99fv3fi2w905zxi0fl7bqgjyhgk0fxjssf";
+  })
+]
diff --git a/pkgs/by-name/mk/mkgmap/testinputs.nix b/pkgs/by-name/mk/mkgmap/testinputs.nix
new file mode 100644
index 000000000000..93c858a38895
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/testinputs.nix
@@ -0,0 +1,66 @@
+{ fetchurl }:
+let
+  fetchTestInput = { res, sha256 }: fetchurl {
+    inherit sha256;
+    url = "https://www.mkgmap.org.uk/testinput/${res}";
+    name = builtins.replaceStrings [ "/" ] [ "__" ] res;
+  };
+in
+[
+  (fetchTestInput {
+    res = "osm/lon1.osm.gz";
+    sha256 = "1r8sl67hayjgybxy9crqwp7f1w0ljxvxh0apqcvr888yhsbb8drv";
+  })
+  (fetchTestInput {
+    res = "osm/uk-test-1.osm.gz";
+    sha256 = "0jdngkjn22jvi8q7hrzpqb9mnjlz82h1dwdmc4qrb64kkhzm4dfk";
+  })
+  (fetchTestInput {
+    res = "osm/uk-test-2.osm.gz";
+    sha256 = "05mw0qcdgki151ldmxayry0gqlb72jm5wrvxq3dkwq5i7jb21qs4";
+  })
+  (fetchTestInput {
+    res = "osm/is-in-samples.osm";
+    sha256 = "18vqfbq25ys59bj6dl6dq3q4m2ri3ki2xazim14fm94k1pbyhbh3";
+  })
+  (fetchTestInput {
+    res = "mp/test1.mp";
+    sha256 = "1dykr0z84c3fqgm9kdp2dzvxc3galjbx0dn9zxjw8cfk7mvnspj2";
+  })
+  (fetchTestInput {
+    res = "img/63240001.img";
+    sha256 = "1wmqgy940q1svazw85z8di20xyjm3vpaiaj9hizr47b549klw74q";
+  })
+  (fetchTestInput {
+    res = "img/63240002.img";
+    sha256 = "12ivywkiw6lrglyk0clnx5ff2wqj4z0c3f5yqjsqlsaawbmxqa1f";
+  })
+  (fetchTestInput {
+    res = "img/63240003.img";
+    sha256 = "19mgxqv6kqk8ahs8s819sj7cc79id67373ckwfsq7vvqyfrbasz1";
+  })
+  (fetchTestInput {
+    res = "hgt/N00W090.hgt.zip";
+    sha256 = "16hb06bgf47sz2mfbbx3xqmrh1nmm04wj4ngm512sng4rjhksxgn";
+  })
+  (fetchTestInput {
+    res = "hgt/N00W091.hgt.zip";
+    sha256 = "153j4wj7170qj81nr7sr6dp9zar62gnrkh6ww62bygpfqqyzdr1x";
+  })
+  (fetchTestInput {
+    res = "hgt/S01W090.hgt.zip";
+    sha256 = "0czgs9rhp7bnzmzm7907vprj3nhm2lj6q1piafk8dm9rcqkfg8sj";
+  })
+  (fetchTestInput {
+    res = "hgt/S01W091.hgt.zip";
+    sha256 = "0z58q3ai499mflxfjqhqv9i1di3fmp05pkv39886k1na107g3wbn";
+  })
+  (fetchTestInput {
+    res = "hgt/S02W090.hgt.zip";
+    sha256 = "0q7817gdxk2vq73ci6ffks288zqywc21f5ns73b6p5ds2lrxhf5n";
+  })
+  (fetchTestInput {
+    res = "hgt/S02W091.hgt.zip";
+    sha256 = "1mwpgd85v9n99gmx2bn8md7d312wvhq86w3c9k92y8ayrs20lmdr";
+  })
+]
diff --git a/pkgs/by-name/mk/mkgmap/update.sh b/pkgs/by-name/mk/mkgmap/update.sh
new file mode 100755
index 000000000000..ddfca9359359
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+version=$(curl -s $2 | sed -n 's#.*<span data-bind="text: current().version">\(.*\)</span>.*#\1#p')
+update-source-version $1 "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c38712e0cdd..677cfb5c758d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4601,7 +4601,6 @@ with pkgs;
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
 
-  mkgmap = callPackage ../applications/misc/mkgmap { };
 
   mkgmap-splitter = callPackage ../applications/misc/mkgmap/splitter { };
 
