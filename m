From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lact: enable failing intel tests since they pass after the update
Date: Sat, 18 Jan 2025 10:36:53 +0000
Message-ID: <374771.patch.3d382f2eb805@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771/commits/3d382f2eb805a966b0c56684d948efd4990e1473
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 341bfc29d811..b6fb06be3fed 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -76,10 +76,6 @@ rustPlatform.buildRustPackage rec {
     # read() looks for the database in /usr/share so we use read_from_file() instead
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'Database::read()' 'Database::read_from_file("${hwdata}/share/hwdata/pci.ids")'
-
-    # test data is probably incorrect for these since the other intel tests pass
-    rm -r lact-daemon/src/tests/data/intel/a380-xe
-    rm -r lact-daemon/src/tests/data/intel/a380-i915
   '';
 
   postInstall = ''
