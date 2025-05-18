From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apple-sdk: Include man pages in fetched SDK
Date: Sun, 18 May 2025 19:39:24 +0000
Message-ID: <408480.patch.7825747b6851@nixpkgs.nixlore.dev>
In-Reply-To: <408480@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480/commits/7825747b68518bcb400286d31cb7d458b4e4231c
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only include the man pages beginning with SDK version 15 to
minimize hash changes.
---
 pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix   | 14 ++++++++++++--
 pkgs/by-name/ap/apple-sdk/metadata/versions.json |  2 +-
 pkgs/by-name/ap/apple-sdk/package.nix            |  5 ++++-
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix
index 57f36c7f2c0e..40042d023497 100644
--- a/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix
@@ -9,6 +9,9 @@
   urls,
   version,
   hash,
+
+  # Include man pages
+  includeMan ? lib.toInt (lib.versions.major version) >= 15,
 }:
 
 fetchurl {
@@ -29,10 +32,17 @@ fetchurl {
 
     src=Library/Developer/CommandLineTools/SDKs/MacOSX${lib.versions.majorMinor version}.sdk
 
-    # Remove unwanted binaries, man pages, and folders from the SDK.
-    rm -rf $src/usr/bin $src/usr/share $src/System/Library/Perl
+    # Remove unwanted binaries and folders from the SDK.
+    rm -rf $src/usr/bin $src/System/Library/Perl
+    if [[ -z "${toString includeMan}" ]]; then
+      rm -rf $src/usr/share
+    fi
 
     mkdir -p "$out"
     cp -rd $src/* "$out"
   '';
+
+  passthru = {
+    inherit includeMan;
+  };
 }
diff --git a/pkgs/by-name/ap/apple-sdk/metadata/versions.json b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
index 8de44211cfa1..86b84e26fa20 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/versions.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
@@ -37,6 +37,6 @@
       "https://web.archive.org/web/20250210234739/https://swcdn.apple.com/content/downloads/36/33/072-44426-A_G1AII30AST/ddbss9h6gse6a32rg6luosbrm6vgniu033/CLTools_macOSNMOS_SDK.pkg"
     ],
     "version": "15.2",
-    "hash": "sha256-OP5Ah/JnSZ6sD42BD5vGDmikgFzjsfFBmz1hvQD1dOI="
+    "hash": "sha256-8L4CEkGlG5xDHLQX5dbublnCPI0RuMzso+v+QVQea5Y="
   }
 }
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 04b32f07a642..8eb9686de16a 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -23,7 +23,10 @@ in
 
 let
   sdkInfo =
-    sdkVersions.${darwinSdkMajorVersion}
+    {
+      includeMan = lib.toInt (lib.versions.major sdkVersion) >= 15;
+    }
+    // sdkVersions.${darwinSdkMajorVersion}
       or (lib.throw "Unsupported SDK major version: ${darwinSdkMajorVersion}");
   sdkVersion = sdkInfo.version;
 
