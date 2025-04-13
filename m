From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "yosys: mark as broken on darwin"
Date: Sun, 13 Apr 2025 23:15:59 +0000
Message-ID: <398462.patch.4f4f5ef5c266@nixpkgs.nixlore.dev>
In-Reply-To: <398462@nixpkgs.nixlore.dev>
References: <398462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398462/commits/4f4f5ef5c2668eac856a2d6faac5def94a8e13a9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ad60ae83a2f2ec0ef5a19db6ca8d6b08089c8b14.
---
 pkgs/development/compilers/yosys/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
index abf678223c14..708d1fd40d10 100644
--- a/pkgs/development/compilers/yosys/default.nix
+++ b/pkgs/development/compilers/yosys/default.nix
@@ -177,11 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://yosyshq.net/yosys/";
     license = licenses.isc;
     platforms = platforms.all;
-    badPlatforms = [
-      # Tests fail
-      # https://github.com/NixOS/nixpkgs/issues/398121
-      lib.systems.inspect.patterns.isDarwin
-    ];
     maintainers = with maintainers; [
       shell
       thoughtpolice
