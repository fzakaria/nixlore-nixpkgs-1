From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] noBrokenSymlinks: apply `lib.recurseIntoAttrs` to set of tests
Date: Sun, 09 Feb 2025 17:45:48 +0000
Message-ID: <380683.patch.0f1794375126@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683/commits/0f1794375126c36acf1cf3dfeb119b5b2b0bb7f6
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with the outer `tests.stdenv.hooks` attrset.
---
 pkgs/test/stdenv/hooks.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index b90b60780b86..aa138040d50f 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -7,7 +7,9 @@
 # ordering should match defaultNativeBuildInputs
 
 {
-  no-broken-symlinks = import ./no-broken-symlinks.nix { inherit stdenv lib pkgs; };
+  no-broken-symlinks = lib.recurseIntoAttrs (
+    import ./no-broken-symlinks.nix { inherit stdenv lib pkgs; }
+  );
   # TODO: add audit-tmpdir
   compress-man-pages =
     let
