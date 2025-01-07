From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspipe: Fix build on OpenBSD
Date: Tue, 07 Jan 2025 08:08:35 +0000
Message-ID: <371719.patch.a426ed3d09b3@nixpkgs.nixlore.dev>
In-Reply-To: <371719@nixpkgs.nixlore.dev>
References: <371719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371719/commits/a426ed3d09b3b68341f7c1cd9fc7c394a65e7d21
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason resholve can figure out that `file` built for
FreeBSD and Linux do not execute arguments, but not for OpenBSD.
Explicitly tell it that there is no problem
---
 pkgs/by-name/le/lesspipe/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/le/lesspipe/package.nix b/pkgs/by-name/le/lesspipe/package.nix
index 0fd06e2758de..7f42f6bbf59a 100644
--- a/pkgs/by-name/le/lesspipe/package.nix
+++ b/pkgs/by-name/le/lesspipe/package.nix
@@ -167,6 +167,7 @@ stdenv.mkDerivation rec {
       };
       execer = [
         "cannot:${iconv}/bin/iconv"
+        "cannot:${file}/bin/file"
       ];
     }}
     ${resholve.phraseSolution "lesscomplete" {
@@ -216,6 +217,9 @@ stdenv.mkDerivation rec {
         ];
         builtin = [ "setopt" ];
       };
+      execer = [
+        "cannot:${file}/bin/file"
+      ];
     }}
   '';
 
