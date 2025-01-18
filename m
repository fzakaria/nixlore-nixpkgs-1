From: "TomatoCream" <dingfengwong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update aeron to 1.47.0
Date: Sat, 18 Jan 2025 15:17:36 +0000
Message-ID: <374826.patch.66811252a194@nixpkgs.nixlore.dev>
In-Reply-To: <374826@nixpkgs.nixlore.dev>
References: <374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374826/commits/66811252a194bf545311aee99e4f2ced3cbe2ad2
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/package.nix |  7 +++++++
 pkgs/by-name/ae/aeron/package.nix     | 25 ++++++++++++++++++++-----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index d9863b75e6ea..d47d938469e1 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -19,6 +19,13 @@
 let
   version = aeron.version;
 
+  sbeAll_1_31_1 = fetchMavenArtifact {
+    groupId = "uk.co.real-logic";
+    version = "1.31.1";
+    artifactId = "sbe-all";
+    hash = "sha512-Ypsk8PbShFOxm49u1L+TTuApaW6ECTSee+hHEhmY/jNi5AymHXBWwDMBMkzC25aowiHLJS5EnzLk6hu9Lea93Q==";
+  };
+
   sbeAll_1_34_1 = fetchMavenArtifact {
     groupId = "uk.co.real-logic";
     version = "1.34.1";
diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index e24a4db1c012..5c8eba634029 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -2,13 +2,14 @@
   lib,
   stdenv,
   fetchMavenArtifact,
-  jdk11,
+  jdk17,
+  jdk ? jdk17,
   makeWrapper,
 }:
 
 let
   pname = "aeron";
-  version = "1.44.1";
+  version = "1.47.0";
   groupId = "io.aeron";
 
   aeronAll_1_40_0 = fetchMavenArtifact {
@@ -67,8 +68,22 @@ let
     hash = "sha256-ZSuTed45BRzr4JJuGeXghUgEifv/FpnCzTNJWa+nwjo=";
   };
 
-  aeronAll = aeronAll_1_44_1;
-  aeronSamples = aeronSamples_1_44_1;
+  aeronAll_1_47_0 = fetchMavenArtifact {
+    inherit groupId;
+    artifactId = "aeron-all";
+    version = "1.47.0";
+    hash = "sha256-CfWsJBpk637o+CKkvpAMS+muEY/8tCh4SkEML8kYY1k=";
+  };
+
+  aeronSamples_1_47_0 = fetchMavenArtifact {
+    inherit groupId;
+    version = "1.47.0";
+    artifactId = "aeron-samples";
+    hash = "sha256-QVlBif/EmzFTB3XPLWXRdZME46Ipky+O300AH+kd9+M=";
+  };
+
+  aeronAll = aeronAll_1_47_0;
+  aeronSamples = aeronSamples_1_47_0;
 
 in
 stdenv.mkDerivation {
@@ -100,7 +115,7 @@ stdenv.mkDerivation {
 
   postFixup = ''
     function wrap {
-      makeWrapper "${jdk11}/bin/java" "$out/bin/$1" \
+      makeWrapper "${jdk}/bin/java" "$out/bin/$1" \
         --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
         --add-flags "--class-path ${aeronAll.jar}" \
         --add-flags "$2"
