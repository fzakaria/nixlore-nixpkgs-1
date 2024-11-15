From: "Brian McGee" <brian@bmcgee.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt2: fix -X flags
Date: Fri, 15 Nov 2024 10:29:03 +0000
Message-ID: <356135.patch.3a59b3205c04@nixpkgs.nixlore.dev>
In-Reply-To: <356135@nixpkgs.nixlore.dev>
References: <356135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356135/commits/3a59b3205c04294bf464fec049fa14256a7ff3a0
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`treefmt --version` incorrectly reports its version as the -X flags needed updated.
---
 pkgs/by-name/tr/treefmt2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt2/package.nix b/pkgs/by-name/tr/treefmt2/package.nix
index 659ba98707d0..1a6c4d0049a2 100644
--- a/pkgs/by-name/tr/treefmt2/package.nix
+++ b/pkgs/by-name/tr/treefmt2/package.nix
@@ -19,8 +19,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X git.numtide.com/numtide/treefmt/build.Name=treefmt"
-    "-X git.numtide.com/numtide/treefmt/build.Version=v${version}"
+    "-X github.com/numtide/treefmt/build.Name=treefmt"
+    "-X github.com/numtide/treefmt/build.Version=v${version}"
   ];
 
   meta = {
