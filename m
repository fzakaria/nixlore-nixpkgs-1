From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colima: use source build lima on darwin too
Date: Wed, 14 May 2025 01:31:12 +0000
Message-ID: <406910.patch.9aa0e679da72@nixpkgs.nixlore.dev>
In-Reply-To: <406910@nixpkgs.nixlore.dev>
References: <406910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406910/commits/9aa0e679da72a6e76a9fdf70f55a9519011b9559
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/co/colima/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index 5337a0c85cde..52cdc4f08e5b 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -6,14 +6,10 @@
   fetchFromGitHub,
   installShellFiles,
   lima,
-  lima-bin,
   makeWrapper,
   qemu,
   testers,
   colima,
-  # use lima-bin on darwin to support native macOS virtualization
-  # https://github.com/NixOS/nixpkgs/pull/209171
-  lima-drv ? if stdenv.hostPlatform.isDarwin then lima-bin else lima,
 }:
 
 buildGoModule rec {
@@ -55,7 +51,7 @@ buildGoModule rec {
     wrapProgram $out/bin/colima \
       --prefix PATH : ${
         lib.makeBinPath [
-          lima-drv
+          lima
           qemu
         ]
       }
