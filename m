From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ma: fix build on non-gcc stdenvs
Date: Sun, 11 May 2025 21:17:57 +0000
Message-ID: <406271.patch.c0f97aca2421@nixpkgs.nixlore.dev>
In-Reply-To: <406271@nixpkgs.nixlore.dev>
References: <406271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406271/commits/c0f97aca24214410ed4f9445ab671dc8cf19ee8d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably fixes Darwin support, which this package originally advertised
when it didn't actually build.
---
 pkgs/by-name/ma/ma/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index ae70df114fc1..3a6e00774344 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation {
     hash = "sha256-1UVxXbN2jSNm13BjyoN3jbKtkO3DUEEHaDOC2Ibbxf4=";
   };
 
+  postPatch = ''
+    substituteInPlace ./build --replace-fail gcc ${lib.getExe stdenv.cc}
+  '';
+
   buildInputs = [
     tclPackages.tk
   ];
