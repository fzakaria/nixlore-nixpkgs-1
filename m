From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azmq: unstable-2023-03-23 -> 1.0.3-unstable-2025-01-19
Date: Thu, 01 May 2025 20:24:00 +0000
Message-ID: <403429.patch.4f7686acce2c@nixpkgs.nixlore.dev>
In-Reply-To: <403429@nixpkgs.nixlore.dev>
References: <403429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403429/commits/4f7686acce2cb565f831f2a3321041179e7aa6e3
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azmq/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azmq/package.nix b/pkgs/by-name/az/azmq/package.nix
index dae49a64b758..9083b28085bc 100644
--- a/pkgs/by-name/az/azmq/package.nix
+++ b/pkgs/by-name/az/azmq/package.nix
@@ -7,17 +7,18 @@
   ninja,
   zeromq,
   catch2,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "azmq";
-  version = "unstable-2023-03-23";
+  version = "1.0.3-unstable-2025-01-19";
 
   src = fetchFromGitHub {
     owner = "zeromq";
     repo = "azmq";
-    rev = "2c1adac46bced4eb74ed9be7c74563bb113eaacf";
-    hash = "sha256-4o1CHlg9kociIL6QN/kU2cojPvFRhtjFmKIAz0dapUM=";
+    rev = "4e8f18bf3ac60f5c8126db61e48927ea19a88195";
+    hash = "sha256-0TYZvQefoW77RXhQ57niXs3Kcz2YHW9cBDNGFU47BBs=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,10 @@ stdenv.mkDerivation {
   # Broken for some reason on this platform.
   doCheck = !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux);
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/zeromq/azmq";
     license = licenses.boost;
