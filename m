From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ranger: follow convention for unstable versions
Date: Wed, 10 Jan 2024 23:31:41 +0000
Message-ID: <280143.patch.ab54efa94c65@nixpkgs.nixlore.dev>
In-Reply-To: <280143@nixpkgs.nixlore.dev>
References: <280143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280143/commits/ab54efa94c6546598d634b18d6cee1930a1f906f
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package is a commit from a repository without a version assigned,
then the version attribute should be the latest upstream version
preceding that commit, followed by -unstable- and the date of the
(fetched) commit. The date must be in "YYYY-MM-DD" format.

Co-authored-by: aleksana <me@aleksana.moe>
---
 pkgs/applications/file-managers/ranger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/ranger/default.nix b/pkgs/applications/file-managers/ranger/default.nix
index c5c43266e558..2e7ea46f7232 100644
--- a/pkgs/applications/file-managers/ranger/default.nix
+++ b/pkgs/applications/file-managers/ranger/default.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ranger";
-  version = "unstable-2023-08-23";
+  version = "1.9.3-unstable-2023-08-23";
 
   src = fetchFromGitHub {
     owner = "ranger";
