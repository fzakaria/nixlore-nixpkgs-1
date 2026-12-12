From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] syncthingtray: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:06 +0000
Message-ID: <601097.patch.c257f6a68b24@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/c257f6a68b24ff8f5ece9242daaee0b2c0694a84
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthingtray/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 487692da34f5..5b94d5e76fff 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -61,18 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals kioPluginSupport [ kdePackages.kio ]
   ++ lib.optionals plasmoidSupport [ kdePackages.libplasma ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     kdePackages.wrapQtAppsHook
     cmake
     kdePackages.qttools
-    # Although these are test dependencies, we add them anyway so that we test
-    # whether the test units compile. On Darwin we don't run the tests but we
-    # still build them.
-    cppunit
-    syncthing
+    syncthing # Server started by the tests
   ]
   ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
 
+  checkInputs = [ cppunit ];
+
   # syncthing server seems to hang on darwin, causing tests to fail.
   doCheck = !stdenv.hostPlatform.isDarwin;
   preCheck = ''
