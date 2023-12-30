From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] yourkit-java: init at 2023.9-b103
Date: Sat, 30 Dec 2023 23:21:22 +0000
Message-ID: <277811.patch.dd7a04b36a19@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/dd7a04b36a19a2841979fa78c5276c1b0bb400d9
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yourkit-java/default.nix            | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/tools/yourkit-java/default.nix

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
new file mode 100644
index 000000000000..ccc55fe3dd58
--- /dev/null
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -0,0 +1,39 @@
+{ fetchzip
+, lib
+, stdenv
+, jdk17
+}:
+let jre = jdk17;
+    vPath = v: lib.elemAt (lib.splitString "-" v) 0;
+    arch = if stdenv.targetPlatform.system == "x86_64-linux"
+           then "x64"
+           else if stdenv.targetPlatform.system == "aarch64-linux"
+           then "arm64"
+           else throw "Unsupported system";
+in
+stdenv.mkDerivation rec {
+  pname = "YourKit-JavaProfiler";
+  version = "2023.9-b103";
+  src = fetchzip {
+    url = "https://download.yourkit.com/yjp/${vPath version}/${pname}-${version}-${arch}.zip";
+    hash = "sha256-fJk39cQEU924FViCwTcISIyhiwJEviVeqxLiNQifRis=";
+  };
+
+  buildInputs = [ jre ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jdk17}/bin/java|' bin/profiler.sh
+    cp -pr bin lib license.html license-redist.txt probes samples $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.yourkit.com";
+    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms.";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ herberteuler ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5a6f9df840..0a6afea9d1fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20451,6 +20451,8 @@ with pkgs;
 
   yodl = callPackage ../development/tools/misc/yodl { };
 
+  yourkit-java = callPackage ../development/tools/yourkit-java { };
+
   yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
 
   yq-go = callPackage ../development/tools/yq-go { };
