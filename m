From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-gyp: change replace-fail to replace-warn
Date: Mon, 14 Apr 2025 17:22:56 +0000
Message-ID: <398623.patch.7f4d5901d66d@nixpkgs.nixlore.dev>
In-Reply-To: <398623@nixpkgs.nixlore.dev>
References: <398623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398623/commits/7f4d5901d66df194d71c92e57cee64f144bc4692
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all files need the replacement, so replace-fail, well, fails.

Fixes #387729
---
 pkgs/by-name/no/node-gyp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-gyp/package.nix b/pkgs/by-name/no/node-gyp/package.nix
index eb9aca673bb9..989f64ed0479 100644
--- a/pkgs/by-name/no/node-gyp/package.nix
+++ b/pkgs/by-name/no/node-gyp/package.nix
@@ -21,7 +21,7 @@
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
-    substituteInPlace gyp/pylib/gyp/**.py --replace-fail sys.platform '"${stdenv.targetPlatform.parsed.kernel.name}"'
+    substituteInPlace gyp/pylib/gyp/**.py --replace-warn sys.platform '"${stdenv.targetPlatform.parsed.kernel.name}"'
   '';
 
   dontNpmBuild = true;
