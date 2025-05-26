From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nekoray: install icon
Date: Mon, 26 May 2025 01:42:50 +0000
Message-ID: <410967.patch.cd6a75f099be@nixpkgs.nixlore.dev>
In-Reply-To: <410967@nixpkgs.nixlore.dev>
References: <410967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410967/commits/cd6a75f099be6b015aa17f3e8a733cdef44cd724
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekoray/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 1dbc4839de32..b568ba1062f2 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 nekoray "$out/share/nekoray/nekoray"
+
+    install -Dm644 "$src/res/public/nekobox.png" "$out/share/pixmaps/nekoray.png"
+
     mkdir -p "$out/bin"
     ln -s "$out/share/nekoray/nekoray" "$out/bin"
 
