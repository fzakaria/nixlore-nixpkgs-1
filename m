From: "Vincent Palmer" <shift@someone.section.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add shift
Date: Fri, 25 Oct 2024 15:02:31 +0000
Message-ID: <351194.patch.249b23be312c@nixpkgs.nixlore.dev>
In-Reply-To: <351194@nixpkgs.nixlore.dev>
References: <351194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351194/commits/249b23be312c765e61ae9c92d38be0b083197d2f
X-GitHub-Login: shift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Palmer <shift@someone.section.me>
---
 maintainers/maintainer-list.nix             |  6 ++++++
 pkgs/by-name/go/go-dnscollector/package.nix | 12 +++++++-----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fed81e98a0ff..5a116984d0e9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19721,6 +19721,12 @@
     github = "shhht";
     githubId = 118352823;
   };
+  shift = {
+    name = "Vincent Palmer";
+    email = "shift@someone.section.me";
+    github = "shift";
+    githubId = 1653;
+  };
   shikanime = {
     name = "William Phetsinorath";
     email = "deva.shikanime@protonmail.com";
diff --git a/pkgs/by-name/go/go-dnscollector/package.nix b/pkgs/by-name/go/go-dnscollector/package.nix
index be6cda25e8cc..ab1d4a44da5e 100644
--- a/pkgs/by-name/go/go-dnscollector/package.nix
+++ b/pkgs/by-name/go/go-dnscollector/package.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 buildGoModule rec {
   pname = "go-dnscollector";
@@ -8,12 +12,11 @@ buildGoModule rec {
     owner = "dmachard";
     repo = "go-dnscollector";
     rev = "v${version}";
-    sha256 = "sha256-+EE9miEm1sHxTHcQ+Zmnj5ljSisKtds9L+SLIvgIfb4="; # Replace with the actual SHA256 of the repo
+    sha256 = "sha256-+EE9miEm1sHxTHcQ+Zmnj5ljSisKtds9L+SLIvgIfb4=";
   };
 
-  # Set Go module dependencies
   vendorHash = "sha256-Njv8EGPS45NpCs0+poBxVGWLHhH+mSZuI80kIpsijDQ=";
-  # Specify any subpackages if necessary
+
   subPackages = [ "." ];
 
   meta = with lib; {
@@ -23,4 +26,3 @@ buildGoModule rec {
     maintainers = with maintainers; [ shift ];
   };
 }
-
