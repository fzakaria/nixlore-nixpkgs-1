From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib-nano: Fix build
Date: Wed, 22 Jan 2025 22:13:08 +0000
Message-ID: <375945.patch.cf69ff82653d@nixpkgs.nixlore.dev>
In-Reply-To: <375945@nixpkgs.nixlore.dev>
References: <375945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375945/commits/cf69ff82653dd459418f93ad2903eda8dc0bbdfe
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original check, while terse, causes the shell to exit after the
`for` loop if any file is non-existent.
---
 pkgs/development/misc/newlib/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index fe71113a6f7d..25eacc38f009 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -118,7 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
         for f in librdimon.a libc.a libm.a libg.a libgloss.a; do
           # Some libraries are only available for specific architectures.
           # For example, librdimon.a is only available on ARM.
-          [ -f "$f" ] && cp "$f" "''${f%%\.a}_nano.a"
+          if [ -f "$f" ]; then
+            dst="''${f%%\.a}_nano.a"
+            >&2 echo "$f -> $dst"
+            cp "$f" "$dst"
+          fi
         done
       )
     ''
