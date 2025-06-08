From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unicon-lang: disable parallel building
Date: Sun, 08 Jun 2025 21:16:47 +0000
Message-ID: <415118.patch.97cdbe833291@nixpkgs.nixlore.dev>
In-Reply-To: <415118@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118/commits/97cdbe833291218c425c28d5ca1b3bc0a9d0eef9
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicon-lang/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicon-lang/package.nix b/pkgs/by-name/un/unicon-lang/package.nix
index 81adb07a3c98..a689939af577 100644
--- a/pkgs/by-name/un/unicon-lang/package.nix
+++ b/pkgs/by-name/un/unicon-lang/package.nix
@@ -45,7 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "fortify" ];
 
-  enableParallelBuilding = true;
+  # Issues when building plugins and running tests on aarch
+  enableParallelBuilding = false;
 
   doCheck = true;
   checkTarget = "Test";
