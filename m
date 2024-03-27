From: "Dan Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] Update lib/network/internal.nix
Date: Wed, 27 Mar 2024 04:33:17 +0000
Message-ID: <299409.patch.18e64c72db66@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/18e64c72db66ad869a5c86808f6e02a2b269433f
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update upper bound check for ipv4 range

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/network/internal.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 8fdf3ae83f94..dcd618872e08 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -113,7 +113,8 @@ rec {
       num:
       if num < 0 then
         throw "lib.network.ipv4._encode: ${toString num} cannot be encoded into an IPv4 address."
-      else if num > 4294967295 then
+      # ipv4 only has 4*8 = 32 bits, so 2^32 addresses
+      else if num >= 4294967296 then
         throw "lib.network.ipv4._encode: ${toString num} is too large to encode into an IPv4 address."
       else
         concatStringsSep "." (
