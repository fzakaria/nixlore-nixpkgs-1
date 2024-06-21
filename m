From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-web: Depend on SystemConfiguration.framework on Darwin
Date: Fri, 21 Jun 2024 16:38:30 +0000
Message-ID: <321563.patch.4a6a82fbadfb@nixpkgs.nixlore.dev>
In-Reply-To: <321563@nixpkgs.nixlore.dev>
References: <321563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321563/commits/4a6a82fbadfb213d763a95a2f1765ff45554f675
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-web/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
index f48634f46208..4f73413d2888 100644
--- a/pkgs/by-name/ni/nix-web/package.nix
+++ b/pkgs/by-name/ni/nix-web/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optional (!stdenv.isDarwin) openssl
-    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);
 
   postPatch = ''
     substituteInPlace nix-web/nix-web.service \
