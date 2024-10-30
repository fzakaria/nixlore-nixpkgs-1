From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot: 1.5.9 -> 1.5.11
Date: Wed, 30 Oct 2024 20:56:42 +0000
Message-ID: <352460.patch.34b0ac8ad43a@nixpkgs.nixlore.dev>
In-Reply-To: <352460@nixpkgs.nixlore.dev>
References: <352460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352460/commits/34b0ac8ad43af06fc5c670814ce5c33a7c428c02
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index 7d1b6d502d17..fb7755e36416 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   fetchNpmDeps,
-  fetchpatch,
   pkg-config,
   nodejs,
   npmHooks,
@@ -12,24 +11,16 @@
 
 buildGoModule rec {
   pname = "coroot";
-  version = "1.5.9";
+  version = "1.5.11";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot";
     rev = "v${version}";
-    hash = "sha256-z6eD+qAdwu7DoyKTlAQqucdWRtT+h4qCPt0eTQceYXw=";
+    hash = "sha256-lHzTKmD3HCwosvs1x6XxmRdiW/ENNGQiR0hzWzdU8EM=";
   };
-  # github.com/grafana/pyroscope-go/godeltaprof 0.1.6 is broken on go 1.23
-  # use patch from https://github.com/coroot/coroot/pull/357 until it gets fixed
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/coroot/coroot/commit/9bf6ac0ad4dfaa7f13e6d9b5ce5e331d1478aafc.patch";
-      hash = "sha256-5otqdYyQ57sNjF84CRgx0wcztsRdTdsNuhEkvGyw7UE=";
-    })
-  ];
 
-  vendorHash = "sha256-W0UNw8FEIHDKQDCjBryDSJB/UhNyAtMxC6A/9lr79sg=";
+  vendorHash = "sha256-YqZHhoaAgubI2+O2CTULXeQocLaz9WGpWRhETIzU7MU=";
   npmDeps = fetchNpmDeps {
     src = "${src}/front";
     hash = "sha256-inZV+iv837+7ntBae/oLSNLxpzoqEcJNPNdBE+osJHQ=";
