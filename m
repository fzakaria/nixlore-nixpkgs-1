From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] musl: grab compat-headers via fetchzip
Date: Thu, 18 Jul 2024 02:18:15 +0000
Message-ID: <328072.patch.43a71073ca9c@nixpkgs.nixlore.dev>
In-Reply-To: <328072@nixpkgs.nixlore.dev>
References: <328072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328072/commits/43a71073ca9c15275476c38e92802d830b5ee4f9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/sources.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/musl/sources.nix b/pkgs/by-name/mu/musl/sources.nix
index 530eedd8953e..9deef7c18438 100644
--- a/pkgs/by-name/mu/musl/sources.nix
+++ b/pkgs/by-name/mu/musl/sources.nix
@@ -1,20 +1,19 @@
 {
   lib,
-  fetchFromGitHub,
   fetchurl,
+  fetchzip,
 }:
 
 {
   # A new source for compat headers: Projeto Pindorama!
   # They did a nice work of seeking the history of them, so let's use it
+  # Let's use fetchzip here since fetchFromGitHub is failing in CI
   musl-compat = {
     pname = "musl-compat";
     version = "0-unstable-2023-06-01";
 
-    src = fetchFromGitHub {
-      owner = "Projeto-Pindorama";
-      repo = "musl-compat";
-      rev = "15a3f6047b5efdeebf07ccdce8ced33692c1bd1c";
+    src = fetchzip {
+      url = "https://github.com/Projeto-Pindorama/musl-compat/archive/refs/tags/20230601.tar.gz";
       hash = "sha256-hwlHOuVSX+54q47fbzmQFY1TPFn7Bp7S5y/vKa6cMHA=";
     };
   };
