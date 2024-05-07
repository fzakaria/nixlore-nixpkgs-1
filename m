From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua54Packages.lgi: mark as broken with Lua versions < 5.1 or >= 5.4
Date: Tue, 07 May 2024 20:35:18 +0000
Message-ID: <309936.patch.492d2739686e@nixpkgs.nixlore.dev>
In-Reply-To: <309936@nixpkgs.nixlore.dev>
References: <309936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309936/commits/492d2739686ea35657b6206f5336562d34c46f25
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index b4b2bfe4af6a..45ee1ba28262 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -225,6 +225,10 @@ in
     preConfigure = ''
       make rock
     '';
+
+    # Lua 5.4 support is experimental at the moment, see
+    # https://github.com/lgi-devs/lgi/pull/249
+    meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
   });
 
   lmathx = prev.luaLib.overrideLuarocks prev.lmathx (drv:
