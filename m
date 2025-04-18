From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cc-wrapper: use lto plugin
Date: Fri, 18 Apr 2025 05:15:25 +0000
Message-ID: <399656.patch.e195a6368962@nixpkgs.nixlore.dev>
In-Reply-To: <399656@nixpkgs.nixlore.dev>
References: <399656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399656/commits/e195a6368962a837ab08f83ea382943877efffc8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index c6e3cb0dc147..c87be97dc9a7 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -854,6 +854,11 @@ stdenvNoCC.mkDerivation {
       echo " -flto -fuse-linker-plugin" >> $out/nix-support/cc-ldflags
     ''
 
+    + optionalString (targetPlatform.useLTO && isGNU) ''
+      echo " -fuse-linker-plugin -Wl,--plugin=${cc}/libexec/gcc/${targetPlatform.config}/14.2.1/liblto_plugin.so" >> $out/nix-support/cc-cflags
+      echo " -fuse-linker-plugin --plugin=${cc}/libexec/gcc/${targetPlatform.config}/14.2.1/liblto_plugin.so" >> $out/nix-support/cc-ldflags
+    ''
+
     ##
     ## Extra custom steps
     ##
