From: "Brendan Jackman" <bhenryj0117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sat, 17 May 2025 22:18:52 +0000
Message-ID: <408168.patch.7b1044ae414f@nixpkgs.nixlore.dev>
In-Reply-To: <408168@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168/commits/7b1044ae414f60830e4d445e196fb99a9e651682
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docopts also includes a shell wrapper. This can be sourced, which
provides a slightly more ergonomic interface. More importantly
though, this is what the examples in the docopts repository use, so
it's much more accessible.

Signed-off-by: Brendan Jackman <bhenryj0117@gmail.com>
---
 pkgs/by-name/do/docopts/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
index f1f8f4ecffe7..e891c55097ce 100644
--- a/pkgs/by-name/do/docopts/package.nix
+++ b/pkgs/by-name/do/docopts/package.nix
@@ -1,4 +1,5 @@
 {
+  pkgs,
   lib,
   buildGoModule,
   fetchFromGitHub,
@@ -23,6 +24,39 @@ buildGoModule rec {
     })
   ];
 
+  postPatch =
+    let
+      path = lib.makeBinPath (
+        with pkgs;
+        [
+          gawk
+          coreutils
+          gnugrep
+        ]
+      );
+    in
+    ''
+
+      # Make docopts.sh get its dependencies from Nix.
+      # First, next to the first non-comment line, inject code to add the
+      # dependencies to the PATH.
+      awk -i inplace '!inserted && !/^#/ {
+        print "__NIX_OLD_PATH=\"$PATH\""
+        print "PATH=\"${path}:$PATH\""
+        inserted = 1
+      }
+      { print }' docopts.sh
+      # Now, since this will be sourced by the user and we don't want to clobber
+      # PATH in their scripts, add a line at the end to restore the old PATH.
+      echo 'PATH="$__NIX_OLD_PPATH"' >> docopts.sh
+    '';
+
+  # Include docopts.sh, which can be sourced for a convenient interface, see:
+  # https://github.com/docopt/docopts/blob/master/examples/arguments_example.sh
+  postInstall = ''
+    cp ./docopts.sh $out/bin/docopts.sh
+  '';
+
   vendorHash = "sha256-+pMgaHB69itbQ+BDM7/oaJg3HrT1UN+joJL7BO/2vxE=";
 
   meta = {
