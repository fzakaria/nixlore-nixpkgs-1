From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: disable pamSupport on darwin
Date: Tue, 16 Jul 2024 17:52:58 +0000
Message-ID: <327705.patch.2802d73beeb2@nixpkgs.nixlore.dev>
In-Reply-To: <327705@nixpkgs.nixlore.dev>
References: <327705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327705/commits/2802d73beeb26dede3749f42b4c88d31148276e0
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index cbafff78bc39..4bb7c0014c0d 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -11,7 +11,7 @@
 , openssh
 , pam
 , sqliteSupport ? true
-, pamSupport ? true
+, pamSupport ? stdenv.hostPlatform.isLinux
 , runCommand
 , brotli
 , xorg
@@ -112,7 +112,6 @@ in buildGoModule rec {
     homepage = "https://about.gitea.com";
     license = licenses.mit;
     maintainers = with maintainers; [ ma27 techknowlogick SuperSandro2000 ];
-    broken = stdenv.isDarwin;
     mainProgram = "gitea";
   };
 }
