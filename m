From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osrm-backend: 5.27.1 -> 5.27.1-unstable-2024-11-03
Date: Mon, 25 Nov 2024 17:25:54 +0000
Message-ID: <359062.patch.d2f4b62a689e@nixpkgs.nixlore.dev>
In-Reply-To: <359062@nixpkgs.nixlore.dev>
References: <359062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359062/commits/d2f4b62a689e01563bd37e93a751911f558ba941
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for newer versions of GCC and Boost and obsoletes our
patch and most of our flags.

Upstream has not cut a release tag in over two years. They have
signalled a desire to make a new release this year, but have limited
resources to do so:

* <https://github.com/Project-OSRM/osrm-backend/issues/6747>
* <https://github.com/Project-OSRM/osrm-backend/issues/6778>
* <https://github.com/Project-OSRM/osrm-backend/issues/7028>

The NixOS test passes, so I think this should be okay and leave this
package in a healthier state than it is currently in.
---
 pkgs/servers/osrm-backend/default.nix | 39 ++++-----------------------
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 5 insertions(+), 36 deletions(-)

diff --git a/pkgs/servers/osrm-backend/default.nix b/pkgs/servers/osrm-backend/default.nix
index 9adbf38811ef..96f7141f953b 100644
--- a/pkgs/servers/osrm-backend/default.nix
+++ b/pkgs/servers/osrm-backend/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "osrm-backend";
-  version = "5.27.1";
+  version = "5.27.1-unstable-2024-11-03";
 
   src = fetchFromGitHub {
     owner = "Project-OSRM";
     repo = "osrm-backend";
-    rev = "v${version}";
-    sha256 = "sha256-3oA/U5O4GLfwMF7x99JQuFK7ewDrLJLh6BBLYfnyNaM=";
+    rev = "3614af7f6429ee35c3f2e836513b784a74664ab6";
+    hash = "sha256-iix++G49cC13wZGZIpXu1SWGtVAcqpuX3GhsIaETzUU=";
   };
 
   nativeBuildInputs = [
@@ -43,37 +43,8 @@ stdenv.mkDerivation rec {
     expat
   ];
 
-  patches = [
-    # gcc-13 build fix:
-    #   https://github.com/Project-OSRM/osrm-backend/pull/6632
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/Project-OSRM/osrm-backend/commit/af59a9cfaee4d601b5c88391624a05f2a38da17b.patch";
-      hash = "sha256-dB9JP/DrJXpFGLD/paein2z64UtHIYZ17ycb91XWpEI=";
-    })
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      # Needed with GCC 12
-      "-Wno-error=stringop-overflow"
-      "-Wno-error=uninitialized"
-      # Needed for GCC 13
-      "-Wno-error=array-bounds"
-    ]
-    ++
-      # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
-      (lib.optionals
-        (
-          stdenv.hostPlatform.isDarwin
-          && stdenv.hostPlatform.isx86_64
-          && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13"
-        )
-        [
-          "-faligned-allocation"
-        ]
-      )
-  );
+  # Needed with GCC 12
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=uninitialized";
 
   postInstall = ''
     mkdir -p $out/share/osrm-backend
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fac12d9e9a1b..a7f2ecabb1e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11859,8 +11859,6 @@ with pkgs;
   opensmtpd-filter-rspamd = callPackage ../servers/mail/opensmtpd/filter-rspamd.nix { };
   osrm-backend = callPackage ../servers/osrm-backend {
     tbb = tbb_2021_11;
-    # https://github.com/Project-OSRM/osrm-backend/issues/6503
-    boost = boost179;
   };
 
   postfix = callPackage ../servers/mail/postfix { };
