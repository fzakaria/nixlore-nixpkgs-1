From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-quickcheck: set strictDeps
Date: Sat, 14 Oct 2023 22:01:49 +0000
Message-ID: <261119.patch.ff71a60a5b48@nixpkgs.nixlore.dev>
In-Reply-To: <261119@nixpkgs.nixlore.dev>
References: <261119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261119/commits/ff71a60a5b48facc6e08a9317346dd84732e8fb1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-quickcheck/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-quickcheck/package.nix b/pkgs/by-name/gu/guile-quickcheck/package.nix
index 9d35bedc21d0..0a7a0c836a64 100644
--- a/pkgs/by-name/gu/guile-quickcheck/package.nix
+++ b/pkgs/by-name/gu/guile-quickcheck/package.nix
@@ -14,7 +14,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-y5msW+mbQ7YeucRS2VNUPokOKoP8g6ysKJ2UMWiIvA4=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  nativeBuildInputs = [ guile pkg-config ];
   buildInputs = [ guile ];
 
   doCheck = !stdenv.isDarwin;
