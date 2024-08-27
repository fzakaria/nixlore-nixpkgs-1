From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volantes-cursors: don't build on aarch64-darwin
Date: Tue, 27 Aug 2024 17:28:06 +0000
Message-ID: <337750.patch.a46499a16df2@nixpkgs.nixlore.dev>
In-Reply-To: <337750@nixpkgs.nixlore.dev>
References: <337750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337750/commits/a46499a16df27c5d55bf8eab1000a869e86ba0aa
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/volantes-cursors/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/icons/volantes-cursors/default.nix b/pkgs/data/icons/volantes-cursors/default.nix
index b7ef49135e93..0e0871a00038 100644
--- a/pkgs/data/icons/volantes-cursors/default.nix
+++ b/pkgs/data/icons/volantes-cursors/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation {
     license = licenses.gpl2;
     maintainers = with maintainers; [ jordanisaacs ];
     platforms = platforms.unix;
+    broken = stdenv.isDarwin && stdenv.isAarch64; # build timeout
   };
 }
