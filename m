From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryubing: fetch from upstream git instance
Date: Fri, 14 Mar 2025 13:30:43 +0000
Message-ID: <389820.patch.8f875b1c5b1a@nixpkgs.nixlore.dev>
In-Reply-To: <389820@nixpkgs.nixlore.dev>
References: <389820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389820/commits/8f875b1c5b1a6d04d3b9b6143778dba985cc7d3b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Github repository got Nintendoed, but the project continues
on a self-hosted Gitlab instance.
---
 pkgs/by-name/ry/ryubing/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index cb2149c0318c..ea7dc3eee921 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -4,7 +4,7 @@
   cctools,
   darwin,
   dotnetCorePackages,
-  fetchFromGitHub,
+  fetchFromGitLab,
   libX11,
   libgdiplus,
   moltenvk,
@@ -32,11 +32,12 @@ buildDotnetModule rec {
   pname = "ryubing";
   version = "1.2.86";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
+    domain = "git.ryujinx.app";
     owner = "Ryubing";
     repo = "Ryujinx";
-    rev = version;
-    hash = "sha256-fRdSmdejTK4BUAw5nj3hGCu5u2yZ+tZDN0PoCRzEZIw=";
+    tag = version;
+    hash = "sha256-Goxg2+zaKaqbGv5q/ril4TBtfTbPEYEwQQ/M6NlEpus=";
   };
 
   nativeBuildInputs = lib.optional stdenv.isDarwin [
