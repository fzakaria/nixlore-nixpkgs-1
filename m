From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] squirreldisk: fix build for release-23.11
Date: Tue, 05 Mar 2024 22:22:35 +0000
Message-ID: <293598.patch.37277ca0878e@nixpkgs.nixlore.dev>
In-Reply-To: <293598@nixpkgs.nixlore.dev>
References: <293598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293598/commits/37277ca0878e7aff9fe170619398019927834a2b
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--replace-fail is only available in master
---
 pkgs/by-name/sq/squirreldisk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
index 6a0f2a639e56..712e2167bf99 100644
--- a/pkgs/by-name/sq/squirreldisk/package.nix
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -57,7 +57,7 @@ in
       mkdir -p frontend-build
       cp -r ${frontend-build}/* frontend-build
 
-      substituteInPlace tauri.conf.json --replace-fail '"distDir": "../dist"' '"distDir": "./frontend-build"'
+      substituteInPlace tauri.conf.json --replace '"distDir": "../dist"' '"distDir": "./frontend-build"'
 
       # Copy pdu binary from nixpkgs, since the default packaged binary has issues.
       cp ${parallel-disk-usage}/bin/pdu bin/pdu-${stdenv.hostPlatform.config}
