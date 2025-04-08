From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.322.0 -> 2.323.0
Date: Tue, 08 Apr 2025 09:15:21 +0000
Message-ID: <397046.patch.95a93f018789@nixpkgs.nixlore.dev>
In-Reply-To: <397046@nixpkgs.nixlore.dev>
References: <397046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397046/commits/95a93f0187890877373e82fcdd8feee0a424b285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b4898697db13a5d297d7d663565e8c7c97f22d6)
---
 pkgs/by-name/gi/github-runner/deps.json   | 30 -----------------------
 pkgs/by-name/gi/github-runner/package.nix |  4 +--
 2 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/deps.json b/pkgs/by-name/gi/github-runner/deps.json
index cadbf5d1076e..04e678ffef63 100644
--- a/pkgs/by-name/gi/github-runner/deps.json
+++ b/pkgs/by-name/gi/github-runner/deps.json
@@ -34,26 +34,6 @@
     "version": "17.12.0",
     "hash": "sha256-lGjifppD0OBMBp28pjUfPipaeXg739n8cPhtHWoo5RE="
   },
-  {
-    "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "7.5.1",
-    "hash": "sha256-q4Q9HtdGbjfih1QegppYaJh1ZrzCzQ56NXM7lQ9ZvU0="
-  },
-  {
-    "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "7.5.1",
-    "hash": "sha256-/Xuu3mzeicfMP4elmXkJvBLsoAye7c57sX+fRmE9yds="
-  },
-  {
-    "pname": "Microsoft.IdentityModel.Logging",
-    "version": "7.5.1",
-    "hash": "sha256-Tro3KKW/WjAnVoaMcOwvLybp+/Mm8GCObS7DPbrNCv4="
-  },
-  {
-    "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "7.5.1",
-    "hash": "sha256-gf0QQMx+/n8AMoH5Yrq17ndbAeFkN95qGVRxmI7J0pE="
-  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
     "version": "17.12.0",
@@ -444,11 +424,6 @@
     "version": "4.3.0",
     "hash": "sha256-XqZWb4Kd04960h4U9seivjKseGA/YEIpdplfHYHQ9jk="
   },
-  {
-    "pname": "System.Buffers",
-    "version": "4.5.1",
-    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
-  },
   {
     "pname": "System.ClientModel",
     "version": "1.1.0",
@@ -554,11 +529,6 @@
     "version": "4.3.0",
     "hash": "sha256-mmJWA27T0GRVuFP9/sj+4TrR4GJWrzNIk2PDrbr7RQk="
   },
-  {
-    "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "7.5.1",
-    "hash": "sha256-1pBDkT0aL2xiPg55728rA0FHIqyCNnrv1TYLjuLnMV8="
-  },
   {
     "pname": "System.IO",
     "version": "4.1.0-rc2-24027",
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 9a943a923f3c..6c1ad918d931 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -25,13 +25,13 @@ assert builtins.all (x: builtins.elem x [ "node20" ]) nodeRuntimes;
 
 buildDotnetModule (finalAttrs: {
   pname = "github-runner";
-  version = "2.322.0";
+  version = "2.323.0";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2HbV1evqZZxyJintJG7kDrBjLFN06nDfR5NRvkw3nTM=";
+    hash = "sha256-3KdNkQKmFR1999e99I4qKsM/10QW8G+7eUK44RisQr8=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git-revision
