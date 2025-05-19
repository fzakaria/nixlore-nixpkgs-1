From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] Revert "Merge branch 'add-sxwm' of github.com:Xano-verse/nixpkgs into add-sxwm"
Date: Mon, 19 May 2025 12:09:53 +0000
Message-ID: <408696.patch.d9384b158ff9@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/d9384b158ff9c61f2b024740f8e77f88542e9e6f
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6a9f834bcc11cc4ec70bd7d397787959fdff71f6, reversing
changes made to 53226e97f9d8b406dabe8231d2a86db98054d3ee.
---
 pkgs/by-name/sx/sxwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index 931b09adf52a..4eff62d1cd05 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -7,14 +7,14 @@
   libXcursor,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation rec {
   pname = "sxwm";
   version = "1.5";
 
   src = fetchFromGitHub {
     owner = "uint23";
     repo = "sxwm";
-    tag = "v${finalAttrs.version}";
+    rev = "v${version}";
     sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
   };
 
