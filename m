From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Thu, 13 Jun 2024 00:01:51 +0000
Message-ID: <319420.patch.b57faa0cf219@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420/commits/b57faa0cf2197cdfbfb3db68066c9d3ab7a6940b
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 522654281f11..08c6bcdcbb98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1448,6 +1448,12 @@ with pkgs;
   #package writers
   writers = callPackage ../build-support/writers { };
 
+  # Useful for creating /usr/bin/env in a build environment to run build scripts with #!/usr/bin/env shebang
+  usrBinEnv = makeSetupHook { name = "create-usr-bin-env"; } (pkgs.writeText "create-usr-bin-env.sh" ''
+    mkdir -m 0755 -p /usr/bin
+    ln -sfn "${pkgs.coreutils}/bin/env" /usr/bin/env
+  '');
+
   # lib functions depending on pkgs
   inherit (import ../pkgs-lib {
     # The `lib` variable in this scope doesn't include any applied lib overlays,
