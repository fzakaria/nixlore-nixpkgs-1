From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/42] m8c: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:42 +0000
Message-ID: <579597.patch.6a2002ffe20b@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/6a2002ffe20b8d43a5c1cc9e74ec1c27a0c21ee5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091942.iXkI4afzRpa2Dkk_O9FcCBfenMjI2An6azh2t_f6Fw8@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/m8/m8c/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/m8/m8c/package.nix b/pkgs/by-name/m8/m8c/package.nix
index 27455eecd011..2b1cedfe246d 100644
--- a/pkgs/by-name/m8/m8c/package.nix
+++ b/pkgs/by-name/m8/m8c/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     libserialport
   ];
 
+  postInstall = ''
+    install -Dm644 ../package/appimage/m8c.appdata.xml -t $out/share/metainfo
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
