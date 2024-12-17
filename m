From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.plc: init at 0.5-1
Date: Tue, 17 Dec 2024 12:53:10 +0000
Message-ID: <365895.patch.75afec03f3b9@nixpkgs.nixlore.dev>
In-Reply-To: <365895@nixpkgs.nixlore.dev>
References: <365895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365895/commits/75afec03f3b9ce91a2fae2d1ada45aed71911f74
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index e6f7737952a6..aecb2c79cf9f 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -123,6 +123,7 @@ nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.
 nvim-nio,,,,,,mrcjkb
 pathlib.nvim,,,,,,
 penlight,,,,,,alerque
+plc,,,,,5.3,
 plenary.nvim,https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec,,,,5.1,
 psl,,,,0.3,,
 rapidjson,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 9591c3d9bb2f..6b3da3cd6d11 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2930,6 +2930,30 @@ buildLuarocksPackage {
   };
 }) {};
 
+plc = callPackage({ buildLuarocksPackage, fetchFromGitHub, fetchurl, luaOlder }:
+buildLuarocksPackage {
+  pname = "plc";
+  version = "0.5-1";
+  knownRockspec = (fetchurl {
+    url    = "mirror://luarocks/plc-0.5-1.rockspec";
+    sha256 = "11b7kw1m74wr1fyvmkp2ilib9zllgkzj6v13grxi6gx2qnnjdhfy";
+  }).outPath;
+  src = fetchFromGitHub {
+    owner = "philanc";
+    repo = "plc";
+    rev = "v0.5";
+    hash = "sha256-CkilV3zSi20icLZrJjdFmF8rZx7vRz2lhxiSAVuJDqA=";
+  };
+
+  disabled = luaOlder "5.3";
+
+  meta = {
+    homepage = "http://github.com/philanc/plc";
+    description = "Pure Lua Crypto";
+    license.fullName = "MIT/X11";
+  };
+}) {};
+
 plenary-nvim = callPackage({ buildLuarocksPackage, fetchFromGitHub, luaAtLeast, luaOlder, luassert }:
 buildLuarocksPackage {
   pname = "plenary.nvim";
