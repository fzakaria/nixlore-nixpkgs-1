From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brlaser: Fix cross compilation
Date: Wed, 29 Jan 2025 11:53:04 +0000
Message-ID: <377737.patch.ad669d4f33bd@nixpkgs.nixlore.dev>
In-Reply-To: <377737@nixpkgs.nixlore.dev>
References: <377737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377737/commits/ad669d4f33bd3720dad3183674a63d265644ea2a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlaser/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index 52fa1d766db4..deeda18924ec 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-1fvO9F7ifbYQHAy54mOx052XutfKXSK6iT/zj4Mhbww=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    cups
+  ];
 
   buildInputs = [
     zlib
