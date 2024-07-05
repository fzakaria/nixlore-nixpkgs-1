From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pkgs.elasticsearch8: add elasticsearch 8.14.1
Date: Fri, 05 Jul 2024 11:14:34 +0000
Message-ID: <324787.patch.6d70f0c32830@nixpkgs.nixlore.dev>
In-Reply-To: <324787@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787/commits/6d70f0c32830742ace451f248133c85eb28d4686
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elasticsearch8/es-cli-8.x.patch        | 13 +++
 .../el/elasticsearch8/es-home-6.x.patch       | 26 ++++++
 pkgs/by-name/el/elasticsearch8/package.nix    | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 4 files changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/el/elasticsearch8/es-cli-8.x.patch
 create mode 100644 pkgs/by-name/el/elasticsearch8/es-home-6.x.patch
 create mode 100644 pkgs/by-name/el/elasticsearch8/package.nix

diff --git a/pkgs/by-name/el/elasticsearch8/es-cli-8.x.patch b/pkgs/by-name/el/elasticsearch8/es-cli-8.x.patch
new file mode 100644
index 000000000000..7c2c4dd526b1
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/es-cli-8.x.patch
@@ -0,0 +1,13 @@
+diff --git a/bin/elasticsearch-cli b/bin/elasticsearch-cli
+index 8d7e65cc382..83c87aaf9bd 100644
+--- a/bin/elasticsearch-cli
++++ b/bin/elasticsearch-cli
+@@ -14,7 +14,7 @@ exec \
+   "$JAVA" \
+   $CLI_JAVA_OPTS \
+   -Dcli.name="$CLI_NAME" \
+-  -Dcli.script="$0" \
++  -Dcli.script="$SCRIPT_NAME" \
+   -Dcli.libs="$CLI_LIBS" \
+   -Des.path.home="$ES_HOME" \
+   -Des.path.conf="$ES_PATH_CONF" \
diff --git a/pkgs/by-name/el/elasticsearch8/es-home-6.x.patch b/pkgs/by-name/el/elasticsearch8/es-home-6.x.patch
new file mode 100644
index 000000000000..aba8d396a69c
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/es-home-6.x.patch
@@ -0,0 +1,26 @@
+diff -Naur a/bin/elasticsearch-env b/bin/elasticsearch-env
+--- a/bin/elasticsearch-env	2017-12-12 13:31:51.000000000 +0100
++++ b/bin/elasticsearch-env	2017-12-18 19:51:12.282809695 +0100
+@@ -19,18 +19,10 @@
+   fi
+ done
+ 
+-# determine Elasticsearch home; to do this, we strip from the path until we find
+-# bin, and then strip bin (there is an assumption here that there is no nested
+-# directory under bin also named bin)
+-ES_HOME=`dirname "$SCRIPT"`
+-
+-# now make ES_HOME absolute
+-ES_HOME=`cd "$ES_HOME"; pwd`
+-
+-while [ "`basename "$ES_HOME"`" != "bin" ]; do
+-  ES_HOME=`dirname "$ES_HOME"`
+-done
+-ES_HOME=`dirname "$ES_HOME"`
++if [ -z "$ES_HOME" ]; then
++    echo "You must set the ES_HOME var" >&2
++    exit 1
++fi
+ 
+ # now set the classpath
+ ES_CLASSPATH="$ES_HOME/lib/*"
diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
new file mode 100644
index 000000000000..a68f48423ae2
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/package.nix
@@ -0,0 +1,86 @@
+{ elk8Version
+, lib
+, stdenv
+, fetchurl
+, makeWrapper
+, jre_headless
+, util-linuxMinimal
+, gnugrep
+, coreutils
+, autoPatchelfHook
+, zlib
+}:
+with lib;
+let
+  util-linux = util-linuxMinimal;
+  info = lib.splitString "-" stdenv.hostPlatform.system;
+  arch = lib.elemAt info 0;
+  plat = lib.elemAt info 1;
+  hashes =
+    {
+      x86_64-linux   = "sha512-Me2f6eKLt3jBBC343EGDswROJQ1e5ddgxOXx/lyC5S4ogu0CgkxFSmT++6oQ+SEr3ptrT6onjiy13GS1eWDaAA==";
+      x86_64-darwin  = "sha512-7U+jUn9T6nLDSkFYItqd28f5Y0ld1/sgvZetwPbJCpxjwj5oOfc8Qssrtp8KiiDQu+dtyGdofFydBj7l16uJJA==";
+      aarch64-linux  = "sha512-qx7IeooPuzkjSwLT3ylxtDpW4gE59Trz5gvenL40rMDPQes/Ivk9qd6mQUan89UTQcgZ/chbs03OTMjjIinc5A==";
+      aarch64-darwin = "sha512-s0buvjH6cH0oRecampyrdpDC5fBzT3i768qf3F+wanbmdapOXivxCxvgfFI1ug2coSXCM2cHubPuZ78VjMnfqA==";
+    };
+
+in
+stdenv.mkDerivation rec {
+  pname = "elasticsearch";
+  version = elk8Version;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/${pname}-${version}-${plat}-${arch}.tar.gz";
+    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
+  };
+
+  patches = [ ./es-home-6.x.patch ./es-cli-8.x.patch ];
+
+  postPatch = ''
+    substituteInPlace bin/elasticsearch-cli --replace-fail \
+      "LAUNCHER_CLASSPATH=\$ES_HOME/lib/*:\$ES_HOME/lib/cli-launcher/*" \
+      "LAUNCHER_CLASSPATH=$out/lib/*:$out/lib/cli-launcher/*"
+  '';
+
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
+
+  buildInputs = [ jre_headless util-linux zlib ];
+
+  runtimeDependencies = [ zlib jre_headless ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    chmod +x $out/bin/*
+
+    substituteInPlace $out/bin/elasticsearch \
+      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
+
+    wrapProgram $out/bin/elasticsearch \
+      --prefix PATH : "${makeBinPath [ util-linux coreutils gnugrep ]}" \
+      --set ES_JAVA_HOME "${jre_headless}" \
+      --set SCRIPT_NAME "$out/bin/elasticsearch"
+
+    esbin=$out/bin/elasticsearch
+
+    for file in $esbin-plugin $esbin-shard $esbin-node $esbin-reset-password; do
+      wrapProgram $file --set ES_JAVA_HOME "${jre_headless}" \
+        --set SCRIPT_NAME "$file"
+    done
+  '';
+
+  passthru = { enableUnfree = true; };
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = licenses.elastic20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ apeschar basvandijk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c520e45cdac5..2adeb2266662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7654,12 +7654,18 @@ with pkgs;
   # The latest version used by elasticsearch, logstash, kibana and the the beats from elastic.
   # When updating make sure to update all plugins or they will break!
   elk7Version = "7.17.16";
+  elk8Version = "8.14.1";
 
   elasticsearch7 = callPackage ../servers/search/elasticsearch/7.x.nix {
     util-linux = util-linuxMinimal;
   };
+
   elasticsearch = elasticsearch7;
 
+  elasticsearch8Plugins = recurseIntoAttrs (
+    callPackage ../servers/search/elasticsearch/plugins.nix { elasticsearch = elasticsearch8; }
+  );
+
   elasticsearch7Plugins = recurseIntoAttrs (
     callPackage ../servers/search/elasticsearch/plugins.nix { elasticsearch = elasticsearch7; }
   );
