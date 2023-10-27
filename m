From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFlutterApplication: fix
Date: Fri, 27 Oct 2023 07:31:00 +0000
Message-ID: <263723.patch.de3c9d0d9430@nixpkgs.nixlore.dev>
In-Reply-To: <263723@nixpkgs.nixlore.dev>
References: <263723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263723/commits/de3c9d0d94302845fe4548b01d7747a9791e773f
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 3e136211655b..fc5c1e4b1686 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -20,7 +20,6 @@
 
 (buildDartApplication.override {
   dart = flutter;
-  fetchDartDeps = fetchDartDeps.override { dart = flutter; };
 }) (args // {
   sdkSetupScript = ''
     # Pub needs SSL certificates. Dart normally looks in a hardcoded path.
@@ -44,8 +43,8 @@
     ''}/bin/dart"
 
     export HOME="$NIX_BUILD_TOP"
-    flutter config --no-analytics &>/dev/null # mute first-run
-    flutter config --enable-linux-desktop >/dev/null
+    ${flutter}/bin/flutter config --no-analytics &>/dev/null # mute first-run
+    ${flutter}/bin/flutter config --enable-linux-desktop >/dev/null
   '';
 
   nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ wrapGAppsHook ];
