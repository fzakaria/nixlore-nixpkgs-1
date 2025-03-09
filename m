From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-cpp: propagate curl and zlib
Date: Sun, 09 Mar 2025 08:59:04 +0000
Message-ID: <388394.patch.ee4bf900d926@nixpkgs.nixlore.dev>
In-Reply-To: <388394@nixpkgs.nixlore.dev>
References: <388394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388394/commits/ee4bf900d926ea561abd181ce28828f83d94996b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are needed when building a downstream package that uses CMake
to find prometheus-cpp as a dependency.
---
 pkgs/by-name/pr/prometheus-cpp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-cpp/package.nix b/pkgs/by-name/pr/prometheus-cpp/package.nix
index 2a0f4a88c5ea..d656565f7bee 100644
--- a/pkgs/by-name/pr/prometheus-cpp/package.nix
+++ b/pkgs/by-name/pr/prometheus-cpp/package.nix
@@ -27,12 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    curl
     gbenchmark
     gtest
+  ];
+  propagatedBuildInputs = [
+    civetweb
+    curl
     zlib
   ];
-  propagatedBuildInputs = [ civetweb ];
   strictDeps = true;
 
   cmakeFlags = [
