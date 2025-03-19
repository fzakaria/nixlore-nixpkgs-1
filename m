From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granted: fix config folder
Date: Wed, 19 Mar 2025 23:36:06 +0000
Message-ID: <391403.patch.d87d01568678@nixpkgs.nixlore.dev>
In-Reply-To: <391403@nixpkgs.nixlore.dev>
References: <391403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391403/commits/d87d01568678bc2acc63dab96b231162ec2f097f
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config folder in granted is set to `.dgranted` by default.
https://github.com/common-fate/granted/blob/e1f1b5ab75424d4534ac715c33d6d1049936e3ba/internal/build/config.go#L5

The `d` is the "development.

Looks like in a typical release process this is overwritten to be `.granted`.
---
 pkgs/by-name/gr/granted/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 1339b6dfdcf6..510d676a1549 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -31,6 +31,7 @@ buildGoModule rec {
     "-X github.com/common-fate/granted/internal/build.Commit=${src.rev}"
     "-X github.com/common-fate/granted/internal/build.Date=1970-01-01-00:00:01"
     "-X github.com/common-fate/granted/internal/build.BuiltBy=Nix"
+    "-X github.com/common-fate/granted/internal/build.ConfigFolderName=.granted"
   ];
 
   subPackages = [
