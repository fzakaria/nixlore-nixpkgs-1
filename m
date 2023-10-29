From: "Bill Thiede" <git@xinu.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fstl: change install hook usage per review suggestion.
Date: Sun, 29 Oct 2023 23:06:42 +0000
Message-ID: <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
In-Reply-To: <264257@nixpkgs.nixlore.dev>
References: <264257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264257/commits/a4cf0ccd5126f7cccb99298f709ff49fb484b4f5
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fstl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
index b6fa382f60ce..c7faf43e24e8 100644
--- a/pkgs/applications/graphics/fstl/default.nix
+++ b/pkgs/applications/graphics/fstl/default.nix
@@ -6,7 +6,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  postInstall = lib.optionalString stdenv.isDarwin ''
+  installPhase = lib.optionalString stdenv.isDarwin ''
     runHook preInstall
 
     mkdir -p $out/Applications
