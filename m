From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editline: recognize `Alt-Left`/`Alt-Right` in more platforms
Date: Sat, 22 Mar 2025 00:38:26 +0000
Message-ID: <391983.patch.dc0daf7b841c@nixpkgs.nixlore.dev>
In-Reply-To: <391983@nixpkgs.nixlore.dev>
References: <391983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391983/commits/dc0daf7b841ca641c3da5cd4b2152680007389f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies a merged but not released patch from upstream (`editline`
has not cut a release since 2020).

See: https://github.com/troglobit/editline/pull/70
See: https://github.com/NixOS/nixpkgs/pull/341131
(cherry picked from commit 3cb09c397b51fe8f14cbec0e558be58aa44148d2)
---
 pkgs/by-name/ed/editline/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index c8f7558f62f7..c45dc0d00964 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -31,6 +31,16 @@ stdenv.mkDerivation rec {
       url = "https://github.com/troglobit/editline/commit/f444a316f5178b8e20fe31e7b2d979e651da077e.patch";
       hash = "sha256-m3jExTkPvE+ZBwHzf/A+ugzzfbLmeWYn726l7Po7f10=";
     })
+
+    # Recognize `Alt-Left` and `Alt-Right` for navigating by words in more
+    # terminals/shells/platforms.
+    #
+    # See: https://github.com/troglobit/editline/pull/70
+    (fetchpatch {
+      name = "alt-left-alt-right-word-navigation.patch";
+      url = "https://github.com/troglobit/editline/commit/fb4d7268de024ed31ad2417f533cc0cbc2cd9b29.diff";
+      hash = "sha256-5zMsmpU5zFoffRUwFhI/vP57pEhGotcMPgn9AfI1SNg=";
+    })
   ];
 
   configureFlags = [ (lib.enableFeature true "sigstop") ];
