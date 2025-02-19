From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetris: init at 0.1.6
Date: Wed, 19 Feb 2025 11:19:40 +0000
Message-ID: <383351.patch.12b7c042bce2@nixpkgs.nixlore.dev>
In-Reply-To: <383351@nixpkgs.nixlore.dev>
References: <383351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383351/commits/12b7c042bce22624a5342bd3e9e2e2c546094175
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetris/package.nix | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/te/tetris/package.nix

diff --git a/pkgs/by-name/te/tetris/package.nix b/pkgs/by-name/te/tetris/package.nix
new file mode 100644
index 000000000000..42cea6500b58
--- /dev/null
+++ b/pkgs/by-name/te/tetris/package.nix
@@ -0,0 +1,63 @@
+{
+  haskellPackages,
+  haskell,
+}:
+
+haskell.lib.compose.justStaticExecutables (
+  haskellPackages.callPackage (
+    {
+      mkDerivation,
+      fetchFromGitHub,
+      lib,
+
+      base,
+      vty,
+      lens,
+      brick,
+      linear,
+      containers,
+      random,
+      transformers,
+      directory,
+      filepath,
+      optparse-applicative,
+      vty-crossplatform,
+      mtl,
+      extra,
+    }:
+    mkDerivation rec {
+      pname = "tetris";
+      version = "0.1.6";
+      src = fetchFromGitHub {
+        repo = "tetris";
+        owner = "Samtay";
+        tag = "v${version}";
+        hash = "sha256-xA2/n5zY01BLKlUI8BVvfuUvsqh2U23XOooTQwXkDpQ=";
+      };
+      libraryHaskellDepends = [
+        base
+        brick
+        containers
+        extra
+        lens
+        linear
+        mtl
+        random
+        transformers
+        vty
+        vty-crossplatform
+      ];
+      executableHaskellDepends = [
+        base
+        directory
+        filepath
+        optparse-applicative
+      ];
+      homepage = "https://github.com/samtay/tetris";
+      changelog = "https://github.com/samtay/tetris/releases/tag/v${version}";
+      license = lib.licenses.bsd3;
+      mainProgram = "tetris";
+      maintainers = [ lib.maintainers.Svenum ];
+    }
+  ) { }
+)
