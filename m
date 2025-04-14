From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] keepassxc: simplify cmakeFlags
Date: Mon, 14 Apr 2025 15:49:09 +0000
Message-ID: <398600.patch.c2a745660537@nixpkgs.nixlore.dev>
In-Reply-To: <398600@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600/commits/c2a7456605372e08440a81417a129406e3490f4d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepassxc/package.nix | 47 +++++++++------------------
 1 file changed, 15 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 26867e9ed779..18f7b02495d7 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -27,13 +27,13 @@
 
   withKeePassBrowser ? true,
   withKeePassBrowserPasskeys ? true,
-  withKeePassFDOSecrets ? true,
+  withKeePassFDOSecrets ? stdenv.hostPlatform.isLinux,
   withKeePassKeeShare ? true,
   withKeePassNetworking ? true,
   withKeePassSSHAgent ? true,
   withKeePassTouchID ? true,
   withKeePassX11 ? true,
-  withKeePassYubiKey ? true,
+  withKeePassYubiKey ? stdenv.hostPlatform.isLinux,
 
   nixosTests,
 }:
@@ -59,36 +59,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./darwin.patch ];
 
-  cmakeFlags =
-    [
-      (lib.cmakeFeature "KEEPASSXC_BUILD_TYPE" "Release")
-      (lib.cmakeBool "WITH_GUI_TESTS" true)
-      (lib.cmakeBool "WITH_XC_UPDATECHECK" false)
-    ]
-    ++ lib.optionals (!withKeePassX11) [
-      (lib.cmakeBool "WITH_XC_X11" false)
-    ]
-    ++ lib.optionals (withKeePassFDOSecrets && stdenv.hostPlatform.isLinux) [
-      (lib.cmakeBool "WITH_XC_FDOSECRETS" true)
-    ]
-    ++ lib.optionals (withKeePassYubiKey && stdenv.hostPlatform.isLinux) [
-      (lib.cmakeBool "WITH_XC_YUBIKEY" true)
-    ]
-    ++ lib.optionals withKeePassBrowser [
-      (lib.cmakeBool "WITH_XC_BROWSER" true)
-    ]
-    ++ lib.optionals withKeePassBrowserPasskeys [
-      (lib.cmakeBool "WITH_XC_BROWSER_PASSKEYS" true)
-    ]
-    ++ lib.optionals withKeePassKeeShare [
-      (lib.cmakeBool "WITH_XC_KEESHARE" true)
-    ]
-    ++ lib.optionals withKeePassNetworking [
-      (lib.cmakeBool "WITH_XC_NETWORKING" true)
-    ]
-    ++ lib.optionals withKeePassSSHAgent [
-      (lib.cmakeBool "WITH_XC_SSHAGENT" true)
-    ];
+  cmakeFlags = [
+    (lib.cmakeFeature "KEEPASSXC_BUILD_TYPE" "Release")
+    (lib.cmakeBool "WITH_GUI_TESTS" true)
+    (lib.cmakeBool "WITH_XC_UPDATECHECK" false)
+    (lib.cmakeBool "WITH_XC_X11" withKeePassX11)
+    (lib.cmakeBool "WITH_XC_BROWSER" withKeePassBrowser)
+    (lib.cmakeBool "WITH_XC_BROWSER_PASSKEYS" withKeePassBrowserPasskeys)
+    (lib.cmakeBool "WITH_XC_KEESHARE" withKeePassKeeShare)
+    (lib.cmakeBool "WITH_XC_NETWORKING" withKeePassNetworking)
+    (lib.cmakeBool "WITH_XC_SSHAGENT" withKeePassSSHAgent)
+    (lib.cmakeBool "WITH_XC_FDOSECRETS" withKeePassFDOSecrets)
+    (lib.cmakeBool "WITH_XC_YUBIKEY" withKeePassYubiKey)
+  ];
 
   doCheck = true;
   checkPhase = ''
