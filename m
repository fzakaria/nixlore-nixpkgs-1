From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pprof: 0-unstable-2024-09-25 -> 0-unstable-2025-03-02
Date: Thu, 06 Mar 2025 17:21:08 +0000
Message-ID: <387655.patch.16dee171ff68@nixpkgs.nixlore.dev>
In-Reply-To: <387655@nixpkgs.nixlore.dev>
References: <387655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387655/commits/16dee171ff6828ea9882c51be3af92e0ae91d074
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pp/pprof/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
index 4f279abc9be6..e967155036e3 100644
--- a/pkgs/by-name/pp/pprof/package.nix
+++ b/pkgs/by-name/pp/pprof/package.nix
@@ -2,19 +2,24 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  libllvm,
 }:
 
 buildGoModule rec {
   pname = "pprof";
-  version = "0-unstable-2024-09-25";
+  version = "0-unstable-2025-03-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    rev = "fa3061bff0bcf0d611f07dbdba73665bd2bbac97";
-    hash = "sha256-wUHCbgmJI3YTettVVrLnRPIexaHuAQDmbnHXPTLBBYM=";
+    rev = "9094ed2288e75ea6574fce30e1474932a96bb048";
+    hash = "sha256-pvjKxBHIL1wq24Hsq3UOtYh+MEH4G1dOSz4lEyiTPRc=";
   };
 
+  nativeCheckInputs = [
+    libllvm
+  ];
+
   postPatch = ''
     rm -rf browsertests   # somewhat independent module to ignore.
   '';
