From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harlequin: add mysql adapter
Date: Sat, 25 Jan 2025 07:36:10 +0000
Message-ID: <376602.patch.c5ac96a011a9@nixpkgs.nixlore.dev>
In-Reply-To: <376602@nixpkgs.nixlore.dev>
References: <376602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376602/commits/c5ac96a011a924cfce06eb6053bff621d8e58044
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index ca41bb550b6d..6aafc8045386 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   versionCheckHook,
   withPostgresAdapter ? true,
+  withMySQLAdapter ? true,
   withBigQueryAdapter ? true,
 }:
 python3Packages.buildPythonApplication rec {
@@ -43,6 +44,7 @@ python3Packages.buildPythonApplication rec {
       packaging
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
+    ++ lib.optionals withMySQLAdapter [ harlequin-mysql ]
     ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ];
 
   pythonRelaxDeps = [
