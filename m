From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcap: fix GCC 14 build
Date: Sun, 05 Jan 2025 19:46:30 +0000
Message-ID: <371233.patch.d12bdcdfa69c@nixpkgs.nixlore.dev>
In-Reply-To: <371233@nixpkgs.nixlore.dev>
References: <371233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371233/commits/d12bdcdfa69cd877d795c736a09b723638c400ab
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
index 2dda691dbeba..cd4f48595c96 100644
--- a/pkgs/by-name/fa/fastcap/package.nix
+++ b/pkgs/by-name/fa/fastcap/package.nix
@@ -54,6 +54,9 @@ stdenv.mkDerivation rec {
     "all"
   ];
 
+  # GCC 14 makes these errors by default
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=return-mismatch -Wno-error=implicit-int";
+
   outputs = [
     "out"
     "doc"
