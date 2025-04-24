From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gawk: 5.3.1 -> 5.3.2"
Date: Thu, 24 Apr 2025 11:26:24 +0000
Message-ID: <401400.c2827277126@nixpkgs.nixlore.dev>
In-Reply-To: <401400@nixpkgs.nixlore.dev>
References: <401400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401400#issuecomment-2827277126
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could also work:
```diff
commit cd2551186c4ad095b49bdb3a55a731557ad1ed96 (HEAD -> staging-gawk)
Author: 0x4A6F <0x4A6F@users.noreply.github.com>
Date:   Thu Apr 24 13:20:22 2025 +0200

    gawk: fix build on darwin

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index f5647f303e12..c9cd7576b391 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -72,6 +72,10 @@ stdenv.mkDerivation rec {
     (if interactive then "--with-readline=${readline.dev}" else "--without-readline")
   ];

+  env = stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+  };
+
   makeFlags = [
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
```
