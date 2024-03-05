From: "Xaver Himmelsbach" <xaver.himmelsbach@check24.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] spotify-backup: call installPhase hooks
Date: Tue, 05 Mar 2024 00:47:10 +0000
Message-ID: <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
In-Reply-To: <293368@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368/commits/103abe50d45545c7d6235bc6b8e632fd4767bd43
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-backup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
index 49bf8e66cfbe..8f02516e0538 100644
--- a/pkgs/by-name/sp/spotify-backup/package.nix
+++ b/pkgs/by-name/sp/spotify-backup/package.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 spotify-backup.py $out/bin/spotify-backup
+    runHook postInstall
   '';
 
   meta = with lib; {
