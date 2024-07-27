From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dooit: pin to python 3.11
Date: Sat, 27 Jul 2024 21:49:27 +0000
Message-ID: <330518.patch.c32bbdcde973@nixpkgs.nixlore.dev>
In-Reply-To: <330518@nixpkgs.nixlore.dev>
References: <330518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330518/commits/c32bbdcde9736b9468a38861f1380d3b46b66be9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency is pinned below 3.12 need to as well
---
 pkgs/by-name/do/dooit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index ea549fff7196..10e9a713fe42 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -1,11 +1,13 @@
 { lib
 , fetchFromGitHub
 , dooit
-, python3
 , testers
 , nix-update-script
+  python311,
 }:
-
+let
+  python3 = python311;
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "dooit";
   version = "2.2.0";
