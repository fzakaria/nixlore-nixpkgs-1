From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: disable build on hydra
Date: Wed, 14 Aug 2024 22:20:48 +0000
Message-ID: <334717.patch.ef7429debcd0@nixpkgs.nixlore.dev>
In-Reply-To: <334717@nixpkgs.nixlore.dev>
References: <334717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334717/commits/ef7429debcd068352426e042580e419e21b07aba
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/tinygo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
index 38f75608b3c7..6f41562847ed 100644
--- a/pkgs/development/compilers/tinygo/default.nix
+++ b/pkgs/development/compilers/tinygo/default.nix
@@ -123,5 +123,6 @@ buildGoModule rec {
     description = "Go compiler for small places";
     license = licenses.bsd3;
     maintainers = with maintainers; [ Madouura muscaln ];
+    hydraPlatforms = [ ]; # src with submodules is 6.3G, hydra fails with "Output limit exceeded"
   };
 }
