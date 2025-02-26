From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] hubble: 0.13.6 -> 1.17.1
Date: Wed, 26 Feb 2025 15:29:40 +0000
Message-ID: <385277.patch.429b582e3774@nixpkgs.nixlore.dev>
In-Reply-To: <385277@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277/commits/429b582e3774201d9b52692300521b55b6451453
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubble/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hu/hubble/package.nix b/pkgs/by-name/hu/hubble/package.nix
index a841d66b74c2..8e540d015303 100644
--- a/pkgs/by-name/hu/hubble/package.nix
+++ b/pkgs/by-name/hu/hubble/package.nix
@@ -1,19 +1,19 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "hubble";
-  version = "0.13.6";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-evtXuVcaKKuAW+04S+IADKf+wJ1MrnGpHLNUbxWd9ZM=";
+    sha256 = "sha256-ZrLb2dITQPd9g4azlidpTHFWNwop0AMKEIzwMX1Y7Jw=";
   };
 
   vendorHash = null;
@@ -21,9 +21,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/cilium/hubble/pkg.GitBranch=none"
-    "-X github.com/cilium/hubble/pkg.GitHash=none"
-    "-X github.com/cilium/hubble/pkg.Version=${version}"
+    "-X github.com/cilium/cilium/hubble/pkg.GitBranch=none"
+    "-X github.com/cilium/cilium/hubble/pkg.GitHash=none"
+    "-X github.com/cilium/cilium/hubble/pkg.Version=${version}"
   ];
 
   # Test fails at Test_getFlowsRequestWithInvalidRawFilters in github.com/cilium/hubble/cmd/observe
@@ -52,6 +52,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       humancalico
       bryanasdev000
+      FKouhai
     ];
   };
 }
