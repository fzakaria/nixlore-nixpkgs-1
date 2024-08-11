From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: add gtk3 as a runtime dependency
Date: Sun, 11 Aug 2024 14:16:29 +0000
Message-ID: <333918.patch.1d82f262cac3@nixpkgs.nixlore.dev>
In-Reply-To: <333918@nixpkgs.nixlore.dev>
References: <333918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333918/commits/1d82f262cac3230bc9d7090bbd181863cc3a5f2f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 2ce474f5969f..8c91a6690895 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -8,6 +8,7 @@
   gnused,
   autoPatchelfHook,
   wrapGAppsHook3,
+  gtk3,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -47,6 +48,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenvNoCC.isDarwin [ undmg ];
 
+  buildInputs = [ gtk3 ];
+
   dontConfigure = true;
   dontBuild = true;
 
