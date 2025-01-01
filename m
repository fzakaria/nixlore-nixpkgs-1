From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zed-editor: add remote_server
Date: Wed, 01 Jan 2025 18:51:19 +0000
Message-ID: <370017.patch.b4c31cf7436e@nixpkgs.nixlore.dev>
In-Reply-To: <370017@nixpkgs.nixlore.dev>
References: <370017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370017/commits/b4c31cf7436e389b8c16a6fc58ccd61a924db11f
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index e566e9d1523a..5394efcf7073 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -39,8 +39,10 @@
   libX11,
   libXext,
   livekit-libwebrtc,
+  testers,
 
   withGLES ? false,
+  buildRemoteServer ? true,
 }:
 
 assert withGLES -> stdenv.hostPlatform.isLinux;
@@ -95,6 +97,8 @@ rustPlatform.buildRustPackage rec {
   pname = "zed-editor";
   version = "0.169.2";
 
+  outputs = [ "out" ] ++ lib.optional buildRemoteServer "remote_server";
+
   src = fetchFromGitHub {
     owner = "zed-industries";
     repo = "zed";
@@ -168,7 +172,7 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [
     "--package=zed"
     "--package=cli"
-  ];
+  ] ++ lib.optional buildRemoteServer "--package=remote_server";
 
   # Required on darwin because we don't have access to the
   # proprietary Metal shader compiler.
@@ -274,6 +278,9 @@ rustPlatform.buildRustPackage rec {
         ${lib.getExe envsubst} < "crates/zed/resources/zed.desktop.in" > "$out/share/applications/dev.zed.Zed.desktop"
       )
     ''
+    + lib.optionalString buildRemoteServer ''
+      install -Dm755 $release_target/remote_server $remote_server/bin/zed-remote-server-stable-$version
+    ''
     + ''
       runHook postInstall
     '';
@@ -302,6 +309,12 @@ rustPlatform.buildRustPackage rec {
     };
     fhs = fhs { };
     fhsWithPackages = f: fhs { additionalPkgs = f; };
+    tests = {
+      remoteServerVersion = testers.testVersion {
+        package = zed-editor.remote_server;
+        command = "zed-remote-server-stable-${version} version";
+      };
+    };
   };
 
   meta = {
