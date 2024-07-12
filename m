From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: allow building in sandbox on darwin
Date: Fri, 12 Jul 2024 20:51:53 +0000
Message-ID: <326653.patch.a3a8e1a34190@nixpkgs.nixlore.dev>
In-Reply-To: <326653@nixpkgs.nixlore.dev>
References: <326653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326653/commits/a3a8e1a3419058cab226248278a09162864085e3
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whatever reason `zip` in this case doesn't seem to be respecting the
`$TMP` or `$TMPDIR` variables, resulting in a permission denied error on
Darwin when sandbox is enabled.

The `-b` flag allows one to manually specify a tempdir, which allows the
build to succeed in spite of sandboxing.

Fixes https://github.com/NixOS/nixpkgs/issues/326380
---
 doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index d4a0bfc9c9ba..4ca330d39272 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -69,8 +69,8 @@ let
       $epubPath
 
     echo "application/epub+zip" > mimetype
-    zip -0Xq "$out" mimetype
-    cd scratch && zip -Xr9D "$out" *
+    zip -0Xq -b "$TMP" "$out" mimetype
+    cd scratch && zip -Xr9D -b "$TMP" "$out" *
   '';
 
   # NB: This file describes the Nixpkgs manual, which happens to use module
