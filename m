From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapvi: fix build with gcc14
Date: Tue, 07 Jan 2025 22:05:00 +0000
Message-ID: <371932.patch.833a894e7f12@nixpkgs.nixlore.dev>
In-Reply-To: <371932@nixpkgs.nixlore.dev>
References: <371932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371932/commits/833a894e7f12d3a6362d7a98841622fbf3165185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldapvi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ld/ldapvi/package.nix b/pkgs/by-name/ld/ldapvi/package.nix
index f7a5cf400f6e..794eb6ef4819 100644
--- a/pkgs/by-name/ld/ldapvi/package.nix
+++ b/pkgs/by-name/ld/ldapvi/package.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation {
     sha256 = "3ef3103030ecb04d7fe80180e3fd490377cf81fb2af96782323fddabc3225030";
   };
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-implicit-function-declaration"
+    "-Wno-error=int-conversion"
+    "-Wno-error=return-mismatch"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     autoconf
