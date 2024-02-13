From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.3a -> 3.4
Date: Tue, 13 Feb 2024 14:01:13 +0000
Message-ID: <288507.r1878009305@nixpkgs.nixlore.dev>
In-Reply-To: <288507@nixpkgs.nixlore.dev>
References: <288507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288507#pullrequestreview-1878009305
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to the [ChangeLog](https://raw.githubusercontent.com/tmux/tmux/3.4/CHANGES) tmux 3.4 _"Add[s] basic support for SIXEL if built with `--enable-sixel`"_

I'd find it convenient if the tmux nixpkgs would by default include support for sixel. Is the following patch something folks find acceptable and also see value in?

```patch
diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index 3cf6172891bd..a126832cd74c 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -10,6 +10,7 @@
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 , withUtf8proc ? true, utf8proc # gets Unicode updates faster than glibc
 , withUtempter ? stdenv.isLinux && !stdenv.hostPlatform.isMusl, libutempter
+, withSixel ? true
 }:
 
 let
@@ -58,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--localstatedir=/var"
   ] ++ lib.optionals withSystemd [ "--enable-systemd" ]
   ++ lib.optionals withUtempter [ "--enable-utempter" ]
-  ++ lib.optionals withUtf8proc [ "--enable-utf8proc" ];
+  ++ lib.optionals withUtf8proc [ "--enable-utf8proc" ]
+  ++ lib.optionals withSixel [ "--enable-sixel" ];
 
   enableParallelBuilding = true;
 
```

Reviewed-by: afh <afh@users.noreply.github.com>
