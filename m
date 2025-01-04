From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkBinaryCache: fix nixos/tests/binary-cache.nix
Date: Sat, 04 Jan 2025 01:30:37 +0000
Message-ID: <370773.patch.6b261ea59dfc@nixpkgs.nixlore.dev>
In-Reply-To: <370773@nixpkgs.nixlore.dev>
References: <370773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370773/commits/6b261ea59dfca3d98a9b237692426eae919d1ddd
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/binary-cache.nix | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
index 3877075143af..b045f1a298f1 100644
--- a/nixos/tests/binary-cache.nix
+++ b/nixos/tests/binary-cache.nix
@@ -9,18 +9,37 @@ import ./make-test-python.nix (
       { pkgs, ... }:
       {
         imports = [ ../modules/installer/cd-dvd/channel.nix ];
-        environment.systemPackages = [ pkgs.python3 ];
-        system.extraDependencies = [ pkgs.hello.inputDerivation ];
+        environment.systemPackages = with pkgs; [
+          openssl
+          python3
+        ];
+
+        # We encrypt the binary cache before putting it on the machine so Nix
+        # doesn't bring any references along.
+        environment.etc."binary-cache.tar.gz.encrypted".source =
+          with pkgs;
+          runCommand "binary-cache.tar.gz.encrypted"
+            {
+              allowReferences = [ ];
+              nativeBuildInputs = [ openssl ];
+            }
+            ''
+              tar -czf tmp.tar.gz -C "${mkBinaryCache { rootPaths = [ hello ]; }}" .
+              openssl enc -aes-256-cbc -salt -in tmp.tar.gz -out $out -k mysecretpassword
+            '';
+
         nix.extraOptions = ''
           experimental-features = nix-command
         '';
       };
 
     testScript = ''
-      # Build the cache, then remove it from the store
-      cachePath = machine.succeed("nix-build --no-out-link -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }'").strip()
-      machine.succeed("cp -r %s/. /tmp/cache" % cachePath)
-      machine.succeed("nix-store --delete " + cachePath)
+      # Decrypt the cache into /tmp/binary-cache.tar.gz
+      machine.succeed("openssl enc -d -aes-256-cbc -in /etc/binary-cache.tar.gz.encrypted -out /tmp/binary-cache.tar.gz -k mysecretpassword")
+
+      # Untar the cache into /tmp/cache
+      machine.succeed("mkdir /tmp/cache")
+      machine.succeed("tar -C /tmp/cache -xf /tmp/binary-cache.tar.gz")
 
       # Sanity test of cache structure
       status, stdout = machine.execute("ls /tmp/cache")
@@ -42,8 +61,7 @@ import ./make-test-python.nix (
       if not match: raise Exception("Couldn't find hello store path in cache")
       storePath = match[1]
 
-      # Delete the store path
-      machine.succeed("nix-store --delete " + storePath)
+      # Make sure the store path doesn't exist yet
       machine.succeed("[ ! -d %s ] || exit 1" % storePath)
 
       # Should be able to build hello using the cache
