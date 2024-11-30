From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-cxx: 0.7.2 -> 0.7.3
Date: Sat, 30 Nov 2024 22:07:33 +0000
Message-ID: <360573.patch.24434c8f5456@nixpkgs.nixlore.dev>
In-Reply-To: <360573@nixpkgs.nixlore.dev>
References: <360573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360573/commits/24434c8f5456a15f9463651c63cb2305fd019842
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove the patch, which is included in the new version.
---
 pkgs/by-name/in/influxdb-cxx/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-cxx/package.nix b/pkgs/by-name/in/influxdb-cxx/package.nix
index 1869990db5e6..4859df6adf79 100644
--- a/pkgs/by-name/in/influxdb-cxx/package.nix
+++ b/pkgs/by-name/in/influxdb-cxx/package.nix
@@ -2,23 +2,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "influxdb-cxx";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "offa";
     repo = "influxdb-cxx";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DFslPrbgqS3JGx62oWlsC+AN5J2CsFjGcDaDRCadw7E=";
+    hash = "sha256-UlCmaw2mWAL5PuNXXGQa602Qxlf5BCr7ZIiShffG74o=";
   };
 
-  patches = [
-    # Fix unclosed test case tag
-    (fetchpatch {
-      url = "https://github.com/offa/influxdb-cxx/commit/b31f94982fd1d50e89ce04f66c694bec108bf470.patch";
-      hash = "sha256-oSdpNlWV744VpzfiWzp0ziNKaReLTlyfJ+SF2qyH+TU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace "-Werror" ""
   '';
