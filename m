From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lua-resty-jwt: unbreak build
Date: Sun, 26 May 2024 14:20:30 +0000
Message-ID: <314863.patch.55952f57a2ee@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863/commits/55952f57a2ee1314c2c5edde372cc1a244b425ad
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch missing submodule providing lua-resty-hmac
---
 pkgs/development/lua-modules/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 3291cc97cf5d..75dda838fec0 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -429,6 +429,13 @@ in
     ];
   });
 
+  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs (oa: {
+    src = oa.src.override {
+      hash = "sha256-5lnr0ka6ijfujiRjqwCPb6jzItXx45FIN8CvhR/KiB8=";
+      fetchSubmodules = true;
+    };
+  });
+
   # lua-resty-session =  prev.lua-resty-session.overrideAttrs (oa: {
   #   # lua_pack and lua-ffi-zlib are unpackaged, causing this package to not evaluate
   #   meta.broken = true;
