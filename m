From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] strace: split man pages off
Date: Thu, 27 Mar 2025 11:44:34 +0000
Message-ID: <393694.patch.0f07bcbaea1a@nixpkgs.nixlore.dev>
In-Reply-To: <393694@nixpkgs.nixlore.dev>
References: <393694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393694/commits/0f07bcbaea1aacb1744dcecdfdc9569aba580819
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace is on every NixOS system. Some people may want to skip `man`
pages to save a bit of closure size, so it makes sense to also do it on
a package like this.

(cherry picked from commit 240d333419d417f24439ba3534884d1daa5c9b3e)
---
 pkgs/by-name/st/strace/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/strace/package.nix b/pkgs/by-name/st/strace/package.nix
index 26e249ac8563..68930c92d64d 100644
--- a/pkgs/by-name/st/strace/package.nix
+++ b/pkgs/by-name/st/strace/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ perl ];
 
