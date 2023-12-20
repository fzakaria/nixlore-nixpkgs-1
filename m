From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: enable-libstdcxx-time in stdcxx
Date: Wed, 20 Dec 2023 20:42:05 +0000
Message-ID: <275716.patch.9c48402dc5c2@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716/commits/9c48402dc5c2ae67cd95a00e93707c49665d6365
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables nanosleep functions in libstdcxx
required for cpp-redis
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index cbe38f1127f3..e797fdd6e0c3 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -156,6 +156,7 @@ let
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
+      "--enable-libstdcxx-time"
       "--enable-languages=${
         lib.concatStringsSep ","
           (  lib.optional langC        "c"
