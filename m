From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turbo: don't redefine `name`
Date: Thu, 26 Sep 2024 12:56:37 +0000
Message-ID: <344645.patch.0eb7e098fe24@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645/commits/0eb7e098fe24dade07604ad44a48c3a13f958000
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/turbo/package.nix b/pkgs/by-name/tu/turbo/package.nix
index c1966e982117..bfc1255eb029 100644
--- a/pkgs/by-name/tu/turbo/package.nix
+++ b/pkgs/by-name/tu/turbo/package.nix
@@ -10,10 +10,9 @@
   disableUpdateNotifier ? true,
 }:
 
-symlinkJoin rec {
+symlinkJoin {
   pname = "turbo";
   inherit (turbo-unwrapped) version;
-  name = "${pname}-${version}";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
