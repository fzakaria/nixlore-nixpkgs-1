From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dbeaver-bin: add `autoPatchelfHook`
Date: Fri, 17 May 2024 06:24:51 +0000
Message-ID: <312374.patch.e2f08e06d820@nixpkgs.nixlore.dev>
In-Reply-To: <312374@nixpkgs.nixlore.dev>
References: <312374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312374/commits/e2f08e06d820a03ce3a8bb72b63e9103710e2896
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 4af2d9153a99..8e0c68b95942 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , openjdk17
 , gnused
+, autoPatchelfHook
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,6 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     gnused
+    autoPatchelfHook
   ];
 
   src =
