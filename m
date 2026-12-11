From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.rustaceanvim: 9.2.22 -> 9.2.23
Date: Fri, 11 Dec 2026 22:27:36 +0000
Message-ID: <601060.patch.e4b566ca4bfd@nixpkgs.nixlore.dev>
In-Reply-To: <601060@nixpkgs.nixlore.dev>
References: <601060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601060/commits/e4b566ca4bfd176a750f16d8f6343d002cce62e5
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 12 ++++++------
 pkgs/development/lua-modules/overrides.nix          |  7 -------
 2 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index d50773c5dcd8..3905b0e2ee64 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5975,21 +5975,21 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rustaceanvim";
-      version = "9.2.2-2";
+      version = "9.2.3-2";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rustaceanvim-9.2.2-2.rockspec";
-          sha256 = "0kar2pgkb0ijbgn8qqz0hb0ykydvpg5i79mc3889jc7h8vmqhba4";
+          url = "mirror://luarocks/rustaceanvim-9.2.3-2.rockspec";
+          sha256 = "0m568a86bkmi3ayam1myadb3pwzjjpanr8m0gnvzwanp1lqly01s";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.2.zip";
-        sha256 = "1ygwwxd4vn6q0mi5qhyzaylq9jpyjqz9w29ck1xf4p58zbdk2ysw";
+        url = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.3.zip";
+        sha256 = "0x30rcqr5fhran6ryz0kc9s1806gydifz4byxdcj9yy3hh49nvlm";
       };
 
       disabled = lua.luaversion != "5.1";
 
       meta = {
-        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.2.zip";
+        homepage = "https://github.com/mrcjkb/rustaceanvim/archive/refs/tags/v9.2.3.zip";
         maintainers = with lib.maintainers; [ mrcjkb ];
         license = lib.licenses.gpl2Only;
         description = "🦀 Supercharge your Rust experience in Neovim! A heavily modified fork of rust-tools.nvim";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index b8f4b374c986..f4b07b833b95 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1194,13 +1194,6 @@ in
   };
 
   rustaceanvim = prev.rustaceanvim.overrideAttrs {
-    patches = [
-      (fetchpatch {
-        name = "rustaceanvim-macos-tests.patch";
-        url = "https://github.com/mrcjkb/rustaceanvim/commit/1d19d8112db57f376e70b24780fb7d15612f4669.patch";
-        hash = "sha256-7Gw4QgVBm7dIMiznGDejQ+aNq+DQEdsxkJ35T5A/EN4=";
-      })
-    ];
     doCheck = lua.luaversion == "5.1";
     nativeCheckInputs = [
       final.nlua
