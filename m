From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-cpp: fix build with clang 16
Date: Fri, 03 Nov 2023 15:57:00 +0000
Message-ID: <265254.patch.a21205d192b5@nixpkgs.nixlore.dev>
In-Reply-To: <265254@nixpkgs.nixlore.dev>
References: <265254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265254/commits/a21205d192b57eccc033a977c5ee1df9836b434e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/yaml-cpp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
index c9468b10b99b..df4c13358f6e 100644
--- a/pkgs/development/libraries/yaml-cpp/default.nix
+++ b/pkgs/development/libraries/yaml-cpp/default.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
     "-DINSTALL_GTEST=false"
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-copy";
+  };
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru.updateScript = gitUpdater {
