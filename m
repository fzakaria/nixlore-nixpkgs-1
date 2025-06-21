From: "Ojas Kavathe" <ojaskavathe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-validation-layers: fix Darwin build by enabling robin-hood-hashing
Date: Sat, 21 Jun 2025 19:29:00 +0000
Message-ID: <418821.patch.41cc14c5267c@nixpkgs.nixlore.dev>
In-Reply-To: <418821@nixpkgs.nixlore.dev>
References: <418821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418821/commits/41cc14c5267cf614eabf22ba6de1d161fa32dc35
X-GitHub-Login: ojaskavathe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-validation-layers/robin-hood-hashing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-validation-layers/robin-hood-hashing.nix b/pkgs/by-name/vu/vulkan-validation-layers/robin-hood-hashing.nix
index 3b36912bc5f7..a384fad8199e 100644
--- a/pkgs/by-name/vu/vulkan-validation-layers/robin-hood-hashing.nix
+++ b/pkgs/by-name/vu/vulkan-validation-layers/robin-hood-hashing.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Faster, more efficient replacement for std::unordered_map / std::unordered_set";
     homepage = "https://github.com/martinus/robin-hood-hashing";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.mit;
     maintainers = [ ];
   };
