From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn-angr: mark as broken on darwin
Date: Tue, 20 May 2025 06:39:38 +0000
Message-ID: <408962.patch.68fdc0273ab7@nixpkgs.nixlore.dev>
In-Reply-To: <408962@nixpkgs.nixlore.dev>
References: <408962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408962/commits/68fdc0273ab782ecc701a186188105beddcab4d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c940e6d868134f7a2946572193e76c0d91ee9e31)
---
 pkgs/by-name/un/unicorn-angr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unicorn-angr/package.nix b/pkgs/by-name/un/unicorn-angr/package.nix
index 18711fc7c8a4..d85ac29a12d2 100644
--- a/pkgs/by-name/un/unicorn-angr/package.nix
+++ b/pkgs/by-name/un/unicorn-angr/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ fab ];
     platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
