From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] fix ld.so on rv32nommu
Date: Tue, 07 May 2024 17:20:20 +0000
Message-ID: <309896.patch.ad2219814dac@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/ad2219814dacbb10d028d2a747b3197e7871b3f2
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index bd639d9b4db4..74ef03e859e2 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -184,7 +184,7 @@ let
       # don't support dynamic linking, but don't get the `staticMarker`.
       # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
       # has the `staticMarker`.
-      isStatic = final.isWasm || final.isRedox || final.isUClibc;
+      isStatic = final.isWasm || final.isRedox;# || final.isUClibc; rv32nommu uclibc is static, but also needs an ld.so
 
       # Just a guess, based on `system`
       inherit
