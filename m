From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xtl: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:04:34 +0000
Message-ID: <601249.patch.4eae6e79ea85@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249/commits/4eae6e79ea85dcabaf45e58562e2aeebb03425e1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtl/package.nix b/pkgs/by-name/xt/xtl/package.nix
index 1594b2bc4aea..c7fea3542d18 100644
--- a/pkgs/by-name/xt/xtl/package.nix
+++ b/pkgs/by-name/xt/xtl/package.nix
@@ -16,12 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Ob9MCfWpfUwlBD3gs9JiqJ+JVsVByaTlSfawmQrnvSw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [ "-DBUILD_TESTS=ON" ];
 
   doCheck = true;
-  nativeCheckInputs = [ doctest ];
+  checkInputs = [ doctest ];
   checkTarget = "xtest";
 
   meta = {
