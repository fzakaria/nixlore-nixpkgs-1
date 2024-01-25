From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nominatim: Add pyosmium to the dependencies
Date: Thu, 25 Jan 2024 21:19:56 +0000
Message-ID: <283861.patch.fdd7755f9373@nixpkgs.nixlore.dev>
In-Reply-To: <283861@nixpkgs.nixlore.dev>
References: <283861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283861/commits/fdd7755f9373f15856a3582596bed0d9a028fb41
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is required to perform updates of nominatim (using
replication --once)
---
 pkgs/servers/nominatim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
index a666da35f4ca..db126863fe04 100644
--- a/pkgs/servers/nominatim/default.nix
+++ b/pkgs/servers/nominatim/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
       jinja2
       pyicu
       datrie
+      pyosmium
     ]))
     # python3Packages.pylint  # We don't want to run pylint because the package could break on pylint bumps which is really annoying.
     # python3Packages.pytest  # disabled since I can't get it to run tests anyway
