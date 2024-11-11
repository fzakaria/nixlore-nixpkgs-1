From: "Andrew Bruce" <andrew.bruce@maersk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waagent: downgrade Python to 3.11
Date: Mon, 11 Nov 2024 10:44:02 +0000
Message-ID: <355176.patch.85f5bfa2dc85@nixpkgs.nixlore.dev>
In-Reply-To: <355176@nixpkgs.nixlore.dev>
References: <355176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355176/commits/85f5bfa2dc8543bc050745518bfa96e126ec78fd
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our previous PR fixed the waagent build: https://github.com/NixOS/nixpkgs/pull/354183

However, at runtime waagent failed because Python 3.12 doesn't have
distutils:

https://docs.python.org/3.10/whatsnew/3.10.html#distutils-deprecated

Downgrading to 3.11 meant that our Azure systems successfully booted and
reported their status.

Co-authored-by: Mansi Gupta <mansi.gupta@maersk.com>
---
 pkgs/by-name/wa/waagent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 8f5085ca9e03..7faf09a421fb 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -2,12 +2,12 @@
   coreutils,
   fetchFromGitHub,
   lib,
-  python3,
+  python311,
   bash,
 }:
 
 let
-  python = python3;
+  python = python311;
 
 in
 python.pkgs.buildPythonApplication rec {
