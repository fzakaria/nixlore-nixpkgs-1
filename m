From: "Andrew Bruce" <andrew.bruce@maersk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waagent: fix build
Date: Thu, 07 Nov 2024 09:55:24 +0000
Message-ID: <354183.patch.c73f4a500a40@nixpkgs.nixlore.dev>
In-Reply-To: <354183@nixpkgs.nixlore.dev>
References: <354183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354183/commits/c73f4a500a40d89f94286b5f913c18684e5c1b51
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use latest Python to avoid https://github.com/NixOS/nixpkgs/issues/353830

Co-authored-by: Sarah Stoltze <sarah.stoltze@maersk.com>
---
 pkgs/by-name/wa/waagent/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 0f643690921f..8f5085ca9e03 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -2,13 +2,12 @@
   coreutils,
   fetchFromGitHub,
   lib,
-  python39,
+  python3,
   bash,
 }:
 
 let
-  # the latest python version that waagent test against according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
-  python = python39;
+  python = python3;
 
 in
 python.pkgs.buildPythonApplication rec {
