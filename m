From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/factorio: add a utility for loading mod list from a lock
Date: Sat, 08 Mar 2025 20:13:35 +0000
Message-ID: <388285.patch.77e3a8925dc9@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285/commits/77e3a8925dc9113e6e51fb839bfe44b30e4f1f42
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use https://github.com/henkkuli/factorio-mod-manager to create a
lock file.
---
 pkgs/by-name/fa/factorio/utils.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index c34172dd0840..de9141985ab1 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -4,6 +4,7 @@
   lib,
   stdenv,
   writeTextFile,
+  fetchurl,
 }:
 let
   inherit (lib)
@@ -83,4 +84,45 @@ in
         cp $src $out/$srcBase
       '';
     };
+
+  modsFromLock =
+    lockFile:
+    let
+      lock = builtins.fromJSON (builtins.readFile lockFile);
+      downloadMod =
+        {
+          name,
+          version,
+          download_url,
+          file_name,
+          sha1,
+        }:
+        let
+          # It is up to the user to tell curl how to authenticate against mods.factorio.com.
+          # The easiest way is to prefetch the file.
+          src = fetchurl {
+            name = file_name;
+            url = "https://mods.factorio.com${download_url}";
+            inherit sha1;
+          };
+
+          mod = stdenv.mkDerivation {
+            inherit src;
+            name = "${name}-${version}";
+            pname = name;
+            inherit version;
+            preferLocalBuild = true;
+            buildCommand = ''
+              mkdir -p $out
+              ln -s $src $out/${file_name}
+            '';
+
+            # The mod has no _Nix_ dependencies
+            deps = [ ];
+          };
+
+        in
+        mod;
+    in
+    map downloadMod lock;
 }
