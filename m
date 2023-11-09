From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] mixRelease: add new option - `removeCookie`
Date: Thu, 09 Nov 2023 06:15:54 +0000
Message-ID: <266397.patch.97d8b8683928@nixpkgs.nixlore.dev>
In-Reply-To: <266397@nixpkgs.nixlore.dev>
References: <266397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266397/commits/97d8b86839287f37157c8cb3d4588ef1bc4f68ac
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index d58510abe98e..777a6a84c221 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -22,6 +22,20 @@
 , elixir ? inputs.elixir
 , hex ? inputs.hex.override { inherit elixir; }
 
+  # Remove releases/COOKIE
+  #
+  # People have different views on the nature of cookies. Some believe that they are
+  # secrets, while others believe they are just ids for clustering nodes.
+  #
+  # If you think cookie is secret, you can set this attr to true, then it will be
+  # removed from nix store. If not, you can set it to false.
+  #
+  # For backward compatibility, it is set to true by default.
+  #
+  # You can always specify a custom cookie by using RELEASE_COOKIE environment
+  # variable, regardless of the value of this attr.
+, removeCookie ? true
+
   # This reduces closure size, but can lead to some hard to understand runtime
   # errors, so use with caution. See e.g.
   # https://github.com/whitfin/cachex/issues/205
@@ -131,12 +145,8 @@ stdenv.mkDerivation (overridable // {
   postFixup = ''
     # Remove files for Microsoft Windows
     rm -f "$out"/bin/*.bat
-
-    # contains secrets and should not be in the nix store
-    # TODO document how to handle RELEASE_COOKIE
-    # secrets should not be in the nix store.
-    # This is only used for connecting multiple nodes
-    if [ -e $out/releases/COOKIE ]; then # absent in special cases, i.e. elixir-ls
+  '' + lib.optionalString removeCookie ''
+    if [ -e $out/releases/COOKIE ]; then
       rm $out/releases/COOKIE
     fi
   '' + lib.optionalString stripDebug ''
