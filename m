From: "rok" <acadx0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oracle-instantclient: support aarch64-darwin
Date: Sun, 18 Aug 2024 07:11:51 +0000
Message-ID: <335529.patch.6a88f46ad6df@nixpkgs.nixlore.dev>
In-Reply-To: <335529@nixpkgs.nixlore.dev>
References: <335529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335529/commits/6a88f46ad6df6901a58b5bf04ae2862c3cb5f969
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oracle-instantclient/default.nix          | 38 ++++++++++++++++---
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
index 87381141d98f..f843451893fa 100644
--- a/pkgs/development/libraries/oracle-instantclient/default.nix
+++ b/pkgs/development/libraries/oracle-instantclient/default.nix
@@ -4,6 +4,7 @@
 , autoPatchelfHook
 , fixDarwinDylibNames
 , unzip
+, _7zz
 , libaio
 , makeWrapper
 , odbcSupport ? true
@@ -25,12 +26,14 @@ let
     x86_64-linux = "21.10.0.0.0";
     aarch64-linux = "19.10.0.0.0";
     x86_64-darwin = "19.8.0.0.0";
+    aarch64-darwin = "23.3.0.23.09";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   directory = {
     x86_64-linux = "2110000";
     aarch64-linux = "191000";
     x86_64-darwin = "198000";
+    aarch64-darwin = "233023";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   # hashes per component and architecture
@@ -56,29 +59,47 @@ let
       tools = "sha256-1xFFGZapFq9ogGQ6ePSv4PrXl5qOAgRZWAp4mJ5uxdU=";
       odbc = "sha256-S6+5P4daK/+nXwoHmOkj4DIkHtwdzO5GOkCCI612bRY=";
     };
+    aarch64-darwin = {
+      basic = "sha256-G83bWDhw9wwjLVee24oy/VhJcCik7/GtKOzgOXuo1/4=";
+      sdk = "sha256-PerfzgietrnAkbH9IT7XpmaFuyJkPHx0vl4FCtjPzLs=";
+      sqlplus = "sha256-khOjmaExAb3rzWEwJ/o4XvRMQruiMw+UgLFtsOGn1nY=";
+      tools = "sha256-gA+SbgXXpY12TidpnjBzt0oWQ5zLJg6wUpzpSd/N5W4=";
+      odbc = "sha256-JzoSdH7mJB709cdXELxWzpgaNTjOZhYH/wLkdzKA2N0=";
+    };
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   # rels per component and architecture, optional
-  rels = { }.${stdenv.hostPlatform.system} or { };
+  rels =
+    {
+      aarch64-darwin = {
+        basic = "1";
+        tools = "1";
+      };
+    }
+    .${stdenv.hostPlatform.system}
+    or {};
 
   # convert platform to oracle architecture names
   arch = {
     x86_64-linux = "linux.x64";
     aarch64-linux = "linux.arm64";
     x86_64-darwin = "macos.x64";
+    aarch64-darwin = "macos.arm64";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   shortArch = {
     x86_64-linux = "linux";
     aarch64-linux = "linux";
     x86_64-darwin = "mac";
+    aarch64-darwin = "mac";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   # calculate the filename of a single zip file
   srcFilename = component: arch: version: rel:
     "instantclient-${component}-${arch}-${version}" +
     (optionalString (rel != "") "-${rel}") +
-    "dbru.zip"; # ¯\_(ツ)_/¯
+    (optionalString (arch == "macos.arm64") ".dmg") +
+    (optionalString (arch != "macos.arm64") "dbru.zip");
 
   # fetcher for the non clickthrough artifacts
   fetcher = srcFilename: hash: fetchurl {
@@ -102,13 +123,18 @@ stdenv.mkDerivation {
     ++ optional stdenv.isLinux libaio
     ++ optional odbcSupport unixODBC;
 
-  nativeBuildInputs = [ makeWrapper unzip ]
+  nativeBuildInputs = [makeWrapper]
     ++ optional stdenv.isLinux autoPatchelfHook
-    ++ optional stdenv.isDarwin fixDarwinDylibNames;
+    ++ optional stdenv.isDarwin fixDarwinDylibNames
+    ++ optional (arch != "macos.arm64") [unzip]
+    ++ optional (arch == "macos.arm64") [_7zz];
 
   outputs = [ "out" "dev" "lib" ];
 
-  unpackCmd = "unzip $curSrc";
+  unpackCmd =
+    if (arch == "macos.arm64")
+    then "7zz x $curSrc -aoa -oinstantclient"
+    else "unzip $curSrc";
 
   installPhase = ''
     mkdir -p "$out/"{bin,include,lib,"share/java","share/${pname}-${version}/demo/"} $lib/lib
@@ -142,7 +168,7 @@ stdenv.mkDerivation {
     '';
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
-    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
+    platforms = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
     maintainers = with maintainers; [ dylanmtaylor ];
     hydraPlatforms = [ ];
   };
