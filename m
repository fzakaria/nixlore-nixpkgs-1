From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbackrest: drop custom installPhase
Date: Sun, 15 Dec 2024 22:24:07 +0000
Message-ID: <365451.patch.b853a407cbc6@nixpkgs.nixlore.dev>
In-Reply-To: <365451@nixpkgs.nixlore.dev>
References: <365451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365451/commits/b853a407cbc60c9466955031de3786e988408808
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbackrest/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index e67e38c598d5..10306a802e12 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -49,14 +49,6 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 -t "$out/bin" src/pgbackrest
-
-    runHook postInstall
-  '';
-
   meta = with lib; {
     description = "Reliable PostgreSQL backup & restore";
     homepage = "https://pgbackrest.org/";
