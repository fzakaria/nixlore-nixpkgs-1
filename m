From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wayland-protocols.updateScript: init
Date: Sat, 12 Oct 2024 17:11:14 +0000
Message-ID: <348117.patch.a6d54d9ee669@nixpkgs.nixlore.dev>
In-Reply-To: <348117@nixpkgs.nixlore.dev>
References: <348117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348117/commits/a6d54d9ee66975b67433dfea2b4342f28b36eda7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayland/protocols.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
index 79aaa69696df..250ffbd29229 100644
--- a/pkgs/development/libraries/wayland/protocols.nix
+++ b/pkgs/development/libraries/wayland/protocols.nix
@@ -2,7 +2,7 @@
 , pkg-config
 , meson, ninja, wayland-scanner
 , python3, wayland
-, testers
+, gitUpdater, testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "wayland-protocols" ];
   };
 
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.freedesktop.org/wayland/wayland-protocols.git";
+  };
   passthru.version = finalAttrs.version;
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
     package = finalAttrs.finalPackage;
