From: "Fred Drake" <fred.drake@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zbctl: 8.2.11 -> 8.6.0
Date: Thu, 17 Oct 2024 00:22:10 +0000
Message-ID: <349170.patch.4e5a1b8732f8@nixpkgs.nixlore.dev>
In-Reply-To: <349170@nixpkgs.nixlore.dev>
References: <349170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349170/commits/4e5a1b8732f8fea36f40a76a055ce922feb1346c
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/zbctl/default.nix | 50 ++++++++++++------------------
 1 file changed, 20 insertions(+), 30 deletions(-)

diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
index 0ec6598a8b8e..98e2827cb3c9 100644
--- a/pkgs/tools/admin/zbctl/default.nix
+++ b/pkgs/tools/admin/zbctl/default.nix
@@ -1,41 +1,31 @@
-{ lib
-, stdenvNoCC
-, fetchurl
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
 }:
-
-stdenvNoCC.mkDerivation rec {
+buildGoModule rec {
   pname = "zbctl";
-  version = "8.2.11";
-
-  src = if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then fetchurl {
-    url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl.darwin";
-    sha256 = "0390n6wmlmfwqf6fvw6wqg6hbrs7bm9x2cdaajlw87377lklypkf";
-  } else if stdenvNoCC.hostPlatform.system == "x86_64-linux" then fetchurl {
-    url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl";
-    sha256 = "081hc0nynwg014lhsxxyin4rc2i9z6wh8q9i98cjjd8kgr41h096";
-  } else throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
+  version = "8.6.0";
 
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+  src = fetchFromGitHub {
+    owner = "camunda-community-hub";
+    repo = "zeebe-client-go";
+    rev = "v${version}";
+    sha256 = "sha256-qr18JByNS2pKA+TCP3eCiFR2cugD0t+mD+4D+fUKhj8=";
+  };
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp $src $out/bin/zbctl
-    chmod +x $out/bin/zbctl
-    runHook postInstall
-  '';
+  vendorHash = null;
+  doCheck = false;
 
   meta = with lib; {
     description = "Command line interface to interact with Camunda 8 and Zeebe";
-    homepage = "https://docs.camunda.io/docs/apis-clients/cli-client/";
-    downloadPage = "https://github.com/camunda/zeebe/releases";
-    changelog = "https://github.com/camunda/zeebe/releases/tag/${version}";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    homepage = "https://github.com/camunda-community-hub/zeebe-client-go";
+    downloadPage = "https://github.com/camunda-community-hub/zeebe-client-go/releases";
+    changelog = "https://github.com/camunda-community-hub/zeebe-client-go/releases/tag/${version}";
+    sourceProvenance = with sourceTypes; [binaryNativeCode];
     license = licenses.asl20;
-    platforms = [ "x86_64-darwin" "x86_64-linux" ];
-    maintainers = with maintainers; [ thetallestjj ];
+    platforms = ["aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux"];
+    maintainers = with maintainers; [thetallestjj fred-drake];
     longDescription = ''
       A command line interface for Camunda Platform 8 designed to create and read resources inside a Zeebe broker.
       It can be used for regular development and maintenance tasks such as:
