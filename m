From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] flopoco: fix strict deps
Date: Thu, 04 Jul 2024 12:09:35 +0000
Message-ID: <324545.patch.7bf49fe2c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <324545@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545/commits/7bf49fe2c1d274b92406b48d6b1be441d57bcf9a
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move flex from buildInputs to nativeBuildInputs
---
 pkgs/applications/science/electronics/flopoco/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/flopoco/default.nix b/pkgs/applications/science/electronics/flopoco/default.nix
index cf0ebf18ff75..e15ef3277a66 100644
--- a/pkgs/applications/science/electronics/flopoco/default.nix
+++ b/pkgs/applications/science/electronics/flopoco/default.nix
@@ -54,12 +54,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     bison
     cmake
+    flex
     installShellFiles
   ];
 
   buildInputs = [
     boost
-    flex
     gmp
     libxml2
     mpfi
