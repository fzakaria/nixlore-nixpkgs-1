From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cctz: unbreak on darwin
Date: Fri, 27 Jun 2025 07:07:52 +0000
Message-ID: <420453.patch.8076307cd0af@nixpkgs.nixlore.dev>
In-Reply-To: <420453@nixpkgs.nixlore.dev>
References: <420453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420453/commits/8076307cd0afcd0d9ca9d54599d394ad55e0442e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cc/cctz/package.nix b/pkgs/by-name/cc/cctz/package.nix
index a28c22d0443f..61c62044086c 100644
--- a/pkgs/by-name/cc/cctz/package.nix
+++ b/pkgs/by-name/cc/cctz/package.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-F4h8nT1karymV16FFHC0ldSbdOOx5AMstqi4Bc5m3UQ=";
   };
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework CoreFoundation";
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   installTargets =
