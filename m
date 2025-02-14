From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fluidd: 1.31.4 -> 1.32.3, build from source
Date: Fri, 14 Feb 2025 14:24:19 +0000
Message-ID: <382068.patch.a2281c7ac726@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068/commits/a2281c7ac726715eb21ea08fb25d806ecfe4f406
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluidd/hardcode-version.patch | 15 +++++++
 pkgs/by-name/fl/fluidd/package.nix            | 39 +++++++++++--------
 2 files changed, 37 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/fl/fluidd/hardcode-version.patch

diff --git a/pkgs/by-name/fl/fluidd/hardcode-version.patch b/pkgs/by-name/fl/fluidd/hardcode-version.patch
new file mode 100644
index 000000000000..4b12a7823464
--- /dev/null
+++ b/pkgs/by-name/fl/fluidd/hardcode-version.patch
@@ -0,0 +1,15 @@
+diff --git a/vite.config.inject-version.ts b/vite.config.inject-version.ts
+index d1321fcf..fb3e4c6d 100644
+--- a/vite.config.inject-version.ts
++++ b/vite.config.inject-version.ts
+@@ -29,9 +29,7 @@ const vitePluginInjectVersion = (): Plugin => {
+   return {
+     name: 'version',
+     config: () => {
+-      const git_hash = child_process
+-        .execSync('git rev-parse --short HEAD')
+-        .toString()
++      const git_hash = '@version@'
+
+       return {
+         define: {
diff --git a/pkgs/by-name/fl/fluidd/package.nix b/pkgs/by-name/fl/fluidd/package.nix
index 275be923db0e..dea7aeb2f819 100644
--- a/pkgs/by-name/fl/fluidd/package.nix
+++ b/pkgs/by-name/fl/fluidd/package.nix
@@ -1,28 +1,33 @@
-{ lib, stdenvNoCC, fetchurl, unzip, nixosTests }:
-
-stdenvNoCC.mkDerivation rec {
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  replaceVars,
+  nixosTests,
+}:
+
+buildNpmPackage rec {
   pname = "fluidd";
-  version = "1.31.4";
+  version = "1.32.3";
 
-  src = fetchurl {
-    name = "fluidd-v${version}.zip";
-    url = "https://github.com/fluidd-core/fluidd/releases/download/v${version}/fluidd.zip";
-    sha256 = "sha256-gqwVZg37pZA+XjT3FpTMYkrOIT1KKUN6upg7e1vh1t0=";
+  src = fetchFromGitHub {
+    owner = "fluidd-core";
+    repo = "fluidd";
+    tag = "v${version}";
+    hash = "sha256-3sfjwwfanmRy45hrjG9X0lYVPsC41S2oZkbISz6YzYo=";
   };
 
-  nativeBuildInputs = [ unzip ];
-
-  dontConfigure = true;
-  dontBuild = true;
+  patches = [
+    (replaceVars ./hardcode-version.patch {
+      inherit version;
+    })
+  ];
 
-  unpackPhase = ''
-    mkdir fluidd
-    unzip $src -d fluidd
-  '';
+  npmDepsHash = "sha256-bwdlBXq1Z6ZoxwGhfMtPQy74/oxRt2aGxh+HXjREWMQ=";
 
   installPhase = ''
     mkdir -p $out/share/fluidd
-    cp -r fluidd $out/share/fluidd/htdocs
+    cp -r dist $out/share/fluidd/htdocs
   '';
 
   passthru.tests = { inherit (nixosTests) fluidd; };
