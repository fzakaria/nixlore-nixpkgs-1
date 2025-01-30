From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbootimage: install exbootimage tool
Date: Thu, 30 Jan 2025 03:46:46 +0000
Message-ID: <377885.patch.475dfe1b552e@nixpkgs.nixlore.dev>
In-Reply-To: <377885@nixpkgs.nixlore.dev>
References: <377885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377885/commits/475dfe1b552eb5fd9d965f7d6db9bdd7a5f3dd28
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package also has a tool for extracting boot images, but it wasn't
installed.
---
 pkgs/by-name/mk/mkbootimage/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
index 91a70173ae05..c990d4a28a6b 100644
--- a/pkgs/by-name/mk/mkbootimage/package.nix
+++ b/pkgs/by-name/mk/mkbootimage/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 mkbootimage -t $out/bin
+    install -Dm755 exbootimage -t $out/bin
 
     runHook postInstall
   '';
