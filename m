From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] keepassxc: remove unnecessary LocalAuthentication dependency on darwin
Date: Mon, 14 Apr 2025 15:49:11 +0000
Message-ID: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
In-Reply-To: <398600@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600/commits/10303baef489ce633b660296746668402846554a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepassxc/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index d62ea8fd7e6d..170cc7bfe8e3 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -23,15 +23,12 @@
   wrapGAppsHook3,
   zlib,
 
-  darwin,
-
   withKeePassBrowser ? true,
   withKeePassBrowserPasskeys ? true,
   withKeePassFDOSecrets ? stdenv.hostPlatform.isLinux,
   withKeePassKeeShare ? true,
   withKeePassNetworking ? true,
   withKeePassSSHAgent ? true,
-  withKeePassTouchID ? true,
   withKeePassX11 ? true,
   withKeePassYubiKey ? stdenv.hostPlatform.isLinux,
 
@@ -154,9 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
       readline
       zlib
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && withKeePassTouchID) [
-      darwin.apple_sdk_11_0.frameworks.LocalAuthentication
-    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libsForQt5.qtmacextras
 
