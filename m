From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependency-track: pin nodejs_20 for frontend
Date: Sat, 04 Jan 2025 13:10:54 +0000
Message-ID: <370848.patch.d5317ca800b6@nixpkgs.nixlore.dev>
In-Reply-To: <370848@nixpkgs.nixlore.dev>
References: <370848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370848/commits/d5317ca800b66ae645e1198d68b944c40fc9427c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using node 22 results in this error when building:

> npm error node-pre-gyp http GET https://github.com/marudor/libxmljs2/releases/download/v0.33.0/node-v127-linux-x64-glibc.tar.gz
> npm error node-pre-gyp ERR! install request to https://github.com/marudor/libxmljs2/releases/download/v0.33.0/node-v127-linux-x64-glibc.tar.gz failed, reason: getaddrinfo EAI_AGAIN github.com

(cherry picked from commit 5967f89f74e84c3a8c150098591b47711ccac0a2)
---
 pkgs/by-name/de/dependency-track/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index 5bbc036f77c5..579fb99badf0 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nodejs_20,
   jre_headless,
   protobuf,
   cyclonedx-cli,
@@ -17,6 +18,9 @@ let
     pname = "dependency-track-frontend";
     inherit version;
 
+    # TODO: pinned due to build error on node 22
+    nodejs = nodejs_20;
+
     src = fetchFromGitHub {
       owner = "DependencyTrack";
       repo = "frontend";
