From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dont build for unsupported platforms
Date: Thu, 30 Nov 2023 04:14:07 +0000
Message-ID: <271101.patch.4a911b319c92@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/4a911b319c922b6c494f1186fb52f87a45519e54
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 6b789116474f..a07751446b31 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -52,6 +52,8 @@ let
             # hydra does not build unfree packages, so tons of them are broken yet not marked meta.broken.
             else if !includeBroken && builtins.elem reason [ "broken" "unfree" ]
             then throw "broken"
+            else if builtins.elem reason [ "unsupported" ]
+            then throw "unsupported"
             else true;
 
           inHydra = true;
