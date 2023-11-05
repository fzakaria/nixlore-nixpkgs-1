From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.writerside: init at 232.10165
Date: Sun, 05 Nov 2023 10:18:16 +0000
Message-ID: <265628.patch.57e4312e9382@nixpkgs.nixlore.dev>
In-Reply-To: <265628@nixpkgs.nixlore.dev>
References: <265628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265628/commits/57e4312e93826ea2fab275bb01e171e801d64b6a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 28 ++++++++++++++++
 .../editors/jetbrains/versions.json           | 32 +++++++++++++++++++
 2 files changed, 60 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 2034da80c658..ac2352cc883a 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -374,6 +374,20 @@ let
       };
     });
 
+  buildWriterside = { pname, version, src, license, description, wmClass, buildNumber, ... }:
+    (mkJetBrainsProduct {
+      inherit pname version src wmClass jdk buildNumber;
+      product = "Writerside";
+      meta = with lib; {
+        homepage = "https://www.jetbrains.com/writerside/";
+        inherit description license platforms;
+        longDescription = ''
+          The most powerful development environment – now adapted for writing documentation
+        '';
+        maintainers = with maintainers; [ jopejoe1 ];
+      };
+    });
+
 in
 
 {
@@ -595,6 +609,20 @@ in
     update-channel = products.webstorm.update-channel;
   };
 
+  writerside = buildWriterside rec {
+    pname = "writerside";
+    version = products.writerside.version;
+    buildNumber = products.writerside.build_number;
+    description = "The most powerful development environment – now adapted for writing documentation";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = products.writerside.url;
+      sha256 = products.writerside.sha256;
+    };
+    wmClass = "jetbrains-writerside";
+    update-channel = products.writerside.update-channel;
+  };
+
   plugins = callPackage ./plugins { };
 
 }
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 5bbbd9dfc7b6..7e4378ab0db9 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -120,6 +120,14 @@
       "sha256": "b57f4a71361a224aeb0e80f2f311f632ab1757356a2de3627ade3e9dd4ee0899",
       "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.3.tar.gz",
       "build_number": "232.10072.28"
+    },
+    "writerside": {
+      "update-channel": "Writerside EAP",
+      "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
+      "version": "2023.2 EAP",
+      "sha256": "d9d7dab78da28b725cf5df7e433003624947e585c914311c90845d49452c3586",
+      "url": "https://download.jetbrains.com/writerside/writerside-232.10165.tar.gz",
+      "build_number": "232.10165"
     }
   },
   "aarch64-linux": {
@@ -243,6 +251,14 @@
       "sha256": "2b0ead390f94c6b1d2069a078d6882e7ff3d0af280ff15b8481606d3f500fe0d",
       "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.3-aarch64.tar.gz",
       "build_number": "232.10072.28"
+    },
+    "writerside": {
+      "update-channel": "Writerside EAP",
+      "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
+      "version": "2023.2 EAP",
+      "sha256": "f3adcb06a80c7ed4a2c56373c63cd6ff744e3859f88de63ac0b82bd3d0d09e0d",
+      "url": "https://download.jetbrains.com/writerside/writerside-232.10165-aarch64.tar.gz",
+      "build_number": "232.10165"
     }
   },
   "x86_64-darwin": {
@@ -366,6 +382,14 @@
       "sha256": "918bb2061d623f736c73b67db929ced2a83013f64d57406af09f5c9df9c7d8cd",
       "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.3.dmg",
       "build_number": "232.10072.28"
+    },
+    "writerside": {
+      "update-channel": "Writerside EAP",
+      "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
+      "version": "2023.2 EAP",
+      "sha256": "78cf63c8ae5d129766e6e146a5e943078103f2990e70b20406d2a5c76ebfaf06",
+      "url": "https://download.jetbrains.com/writerside/writerside-232.10165.dmg",
+      "build_number": "232.10165"
     }
   },
   "aarch64-darwin": {
@@ -489,6 +513,14 @@
       "sha256": "8811624166bf11d591bcf24fee0087861c3193a79aecb7159cced17737d88517",
       "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2.3-aarch64.dmg",
       "build_number": "232.10072.28"
+    },
+    "writerside": {
+      "update-channel": "Writerside EAP",
+      "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
+      "version": "2023.2 EAP",
+      "sha256": "c43ff0a06e9f057bb3d0a9f979439e14e25aa9eeb83e5aa47e65e79a81b6156e",
+      "url": "https://download.jetbrains.com/writerside/writerside-232.10165-aarch64.dmg",
+      "build_number": "232.10165"
     }
   }
 }
