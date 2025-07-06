From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.Po4a: backport upstream test fix
Date: Sun, 06 Jul 2025 11:14:37 +0000
Message-ID: <422913.patch.68db9c0ed89b@nixpkgs.nixlore.dev>
In-Reply-To: <422913@nixpkgs.nixlore.dev>
References: <422913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422913/commits/68db9c0ed89bb269846124f1cbe6f9738ce170cb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Po4a/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 399149b839f1..19dca9e70b46 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -62,6 +62,11 @@ buildPerlPackage rec {
       url = "https://github.com/mquinson/po4a/commit/28fe52651eb8096d97d6bd3a97b3168522ba5306.patch";
       hash = "sha256-QUXxkSzcnwRvU+2y2KoBXmtfE8qTZ2BV0StkJHqZehQ=";
     })
+    (fetchpatch {
+      name = "gettext-0.25.patch";
+      url = "https://github.com/mquinson/po4a/commit/7d88a5e59606a9a29ffe73325fff4a5ddb865d5c.patch";
+      hash = "sha256-5x+EX++v7DxOHOZgRM2tv5eNN1Gy28f+qaqH27emZhk=";
+    })
   ];
 
   # TODO: TermReadKey was temporarily removed from propagatedBuildInputs to unfreeze the build
