From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zon2nix: fix build on Darwin
Date: Sat, 14 Dec 2024 05:13:19 +0000
Message-ID: <365113.patch.cb34fe7ccb73@nixpkgs.nixlore.dev>
In-Reply-To: <365113@nixpkgs.nixlore.dev>
References: <365113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365113/commits/cb34fe7ccb736c0763ead4bb9e83c983b733fce4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zon2nix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zo/zon2nix/package.nix b/pkgs/by-name/zo/zon2nix/package.nix
index 82135e9ddd2b..953ee8eece32 100644
--- a/pkgs/by-name/zo/zon2nix/package.nix
+++ b/pkgs/by-name/zo/zon2nix/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   zig_0_11,
   nix,
+  apple-sdk_11,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,8 @@ stdenv.mkDerivation rec {
     zig_0_11.hook
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+
   zigBuildFlags = [
     "-Dnix=${lib.getExe nix}"
   ];
