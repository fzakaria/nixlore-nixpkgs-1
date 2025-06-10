From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] memtree: prune `src`
Date: Tue, 10 Jun 2025 13:25:28 +0000
Message-ID: <415575.patch.4e15e5bade14@nixpkgs.nixlore.dev>
In-Reply-To: <415575@nixpkgs.nixlore.dev>
References: <415575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415575/commits/4e15e5bade143b0fd9e7950f09a1a981062a07a3
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index 925cb38a020e..80810756d3e6 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -14,7 +14,10 @@ python3Packages.buildPythonApplication {
     owner = "nicoonoclaste";
     repo = "memtree";
     rev = "ad1a7d1e4fa5f195c2aa1012101d01ab580a05e8";
-    hash = "sha256-UmleB7wr1bh9t7vwt3o8Uwp3LUzAzB5jlPi3OvgECAg=";
+    hash = "sha256-stIRBXhaLqYsN2WMQnu46z39ssantzM8M6T3kCOoZKc=";
+
+    # Remove irrelevant content, avoid src hash change on flake.lock updates etc.
+    postFetch = "rm -r $out/.* $out/flake.* $out/bors.toml";
   };
 
   build-system = with python3Packages; [
