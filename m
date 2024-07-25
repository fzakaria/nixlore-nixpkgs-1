From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/darwin-packages.nix: fix eval for android cross
Date: Thu, 25 Jul 2024 01:30:08 +0000
Message-ID: <329776.patch.eafb422a4730@nixpkgs.nixlore.dev>
In-Reply-To: <329776@nixpkgs.nixlore.dev>
References: <329776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329776/commits/eafb422a4730554b5c56915830b58b2a37f09a9f
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwinSdkVersion can be set to sdkVer, if set, in lib/system/default.nix
to support legacy systems. This will trigger eval errors on systems that
set sdkVer to a version that isn't supported by darwin. This change
updates a check that darwinSdkVersion is valid only when
stdenv.hostPlatform.isDarwin is set.
---
 pkgs/top-level/darwin-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 486d3964fdd5..6d0ef0051276 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -55,7 +55,11 @@ makeScopeWithSplicing' {
     "10.12" = apple_sdk_10_12;
     "11.0" = apple_sdk_11_0;
   }.${stdenv.hostPlatform.darwinSdkVersion}
-  or (throw "Unsupported sdk: ${stdenv.hostPlatform.darwinSdkVersion}");
+  or ((if stdenv.hostPlatform.isDarwin then throw else lib.flip lib.trace apple_sdk_11_0)
+    # darwinSdkVersion gets set to sdkVer as a fallback and some non-darwin
+    # platforms, android, use sdkVer causing this check to fail
+    "Unsupported darwinSdkVersion: ${stdenv.hostPlatform.darwinSdkVersion}"
+  );
 
   # Pick the source of libraries: either Apple's open source releases, or the
   # SDK.
