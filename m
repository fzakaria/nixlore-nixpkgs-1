From: "Alastair Robertson" <ajor@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: Source from "bpftrace" instead of "iovisor"
Date: Wed, 07 Aug 2024 16:49:45 +0000
Message-ID: <333030.patch.c74c1d96069d@nixpkgs.nixlore.dev>
In-Reply-To: <333030@nixpkgs.nixlore.dev>
References: <333030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333030/commits/c74c1d96069d6b8c31c2175cfcb369da50d1601e
X-GitHub-Login: ajor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bpftrace repository moved to its own GitHub organisation earlier in
the year. The old iovisor links redirect to the new org, so nothing was
broken - this change is just cosmetic.
---
 pkgs/by-name/bp/bpftrace/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index f1dc1bb4fd7d..d4002ac1fb6d 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "0.21.2";
 
   src = fetchFromGitHub {
-    owner = "iovisor";
+    owner = "bpftrace";
     repo  = "bpftrace";
     rev   = "v${version}";
     hash  = "sha256-/2m+5iFE7R+ZEc/VcgWAhkLD/jEK88roUUOUyYODi0U=";
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
 
   # tests aren't built, due to gtest shenanigans. see:
   #
-  #     https://github.com/iovisor/bpftrace/issues/161#issuecomment-453606728
-  #     https://github.com/iovisor/bpftrace/pull/363
+  #     https://github.com/bpftrace/bpftrace/issues/161#issuecomment-453606728
+  #     https://github.com/bpftrace/bpftrace/pull/363
   #
   cmakeFlags = [
     "-DBUILD_TESTING=FALSE"
@@ -76,8 +76,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "High-level tracing language for Linux eBPF";
-    homepage    = "https://github.com/iovisor/bpftrace";
-    changelog   = "https://github.com/iovisor/bpftrace/releases/tag/v${version}";
+    homepage    = "https://github.com/bpftrace/bpftrace";
+    changelog   = "https://github.com/bpftrace/bpftrace/releases/tag/v${version}";
     mainProgram = "bpftrace";
     license     = licenses.asl20;
     maintainers = with maintainers; [ rvl thoughtpolice martinetd mfrw ];
