From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemo-emblems: Disable nixpkgs-update
Date: Fri, 08 Nov 2024 10:07:08 +0000
Message-ID: <354445.patch.39278a04ce2d@nixpkgs.nixlore.dev>
In-Reply-To: <354445@nixpkgs.nixlore.dev>
References: <354445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354445/commits/39278a04ce2db56f61b02b9ebb3ea49d31930f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags are sometimes nemo-emblems-${version} and sometimes ${version},
in most cases I guess will just discover and do these updates manually.
---
 pkgs/by-name/ne/nemo-emblems/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nemo-emblems/package.nix b/pkgs/by-name/ne/nemo-emblems/package.nix
index a0bff1d11f66..6f87281ed08c 100644
--- a/pkgs/by-name/ne/nemo-emblems/package.nix
+++ b/pkgs/by-name/ne/nemo-emblems/package.nix
@@ -8,6 +8,7 @@ python3.pkgs.buildPythonApplication rec {
   pname = "nemo-emblems";
   version = "6.2.1";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
