From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helmsman: only build helsman subPackage
Date: Mon, 11 Nov 2024 22:43:54 +0000
Message-ID: <355293.patch.19c58a0fa8e1@nixpkgs.nixlore.dev>
In-Reply-To: <355293@nixpkgs.nixlore.dev>
References: <355293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355293/commits/19c58a0fa8e13fa72c6ccba1a8d446c2a7de68ba
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

helmsman drv would otherwise try to build the following subPackages:
https://github.com/Praqma/helmsman/tree/dadf5fa910fb25e48b617cb71f7f380d53970ea1/internal
---
 pkgs/by-name/he/helmsman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index d477fec2940b..d78753c79ccd 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
     sha256 = "sha256-u/Fj3A81hH7i1yTg+kcqCPrwEkj0cyhZvNzRYURDoZU=";
   };
 
+  subPackages = [ "cmd/helmsman" ];
+
   vendorHash = "sha256-3eIMMKMvRzOSMvufETR9H1PnPDeEc+su8UuvbQJZ7kI=";
 
   doCheck = false;
