From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: mark as broken on darwin
Date: Sat, 12 Apr 2025 10:06:06 +0000
Message-ID: <398107.patch.ad60ae83a2f2@nixpkgs.nixlore.dev>
In-Reply-To: <398107@nixpkgs.nixlore.dev>
References: <398107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398107/commits/ad60ae83a2f2ec0ef5a19db6ca8d6b08089c8b14
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/398121
---
 pkgs/development/compilers/yosys/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
index 708d1fd40d10..abf678223c14 100644
--- a/pkgs/development/compilers/yosys/default.nix
+++ b/pkgs/development/compilers/yosys/default.nix
@@ -177,6 +177,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://yosyshq.net/yosys/";
     license = licenses.isc;
     platforms = platforms.all;
+    badPlatforms = [
+      # Tests fail
+      # https://github.com/NixOS/nixpkgs/issues/398121
+      lib.systems.inspect.patterns.isDarwin
+    ];
     maintainers = with maintainers; [
       shell
       thoughtpolice
