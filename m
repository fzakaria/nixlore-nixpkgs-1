From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] jo: add updateScript
Date: Sat, 17 May 2025 17:52:08 +0000
Message-ID: <408071.patch.354c05117809@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071/commits/354c051178092c422a3b60f1102cf3b696a58c1b
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
index a094cc64937a..1a0e0c67d3e2 100644
--- a/pkgs/by-name/jo/jo/package.nix
+++ b/pkgs/by-name/jo/jo/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pandoc,
   pkg-config,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,8 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Small utility to create JSON objects";
     homepage = "https://github.com/jpmens/jo";
