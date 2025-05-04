From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luaPackages.lux-lua: init at 0.1.0
Date: Sun, 04 May 2025 21:58:00 +0000
Message-ID: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226/commits/d596e607f805a8263954b784ee93451e99edd122
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/lux-lua.nix   | 90 ++++++++++++++++++++++
 pkgs/development/lua-modules/overrides.nix |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/lua-modules/lux-lua.nix

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
new file mode 100644
index 000000000000..68bff7b01f91
--- /dev/null
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -0,0 +1,90 @@
+{
+  fetchFromGitHub,
+  gnupg,
+  gpgme,
+  isLuaJIT,
+  lib,
+  libgit2,
+  libgpg-error,
+  lua,
+  nix,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+let
+  luaMajorMinor = lib.take 2 (lib.splitVersion lua.version);
+  luaVersionDir = if isLuaJIT then "jit" else lib.concatStringsSep "." luaMajorMinor;
+  luaFeature = if isLuaJIT then "luajit" else "lua${lib.concatStringsSep "" luaMajorMinor}";
+in
+rustPlatform.buildRustPackage rec {
+  pname = "lux-lua";
+
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nvim-neorocks";
+    repo = "lux";
+    # NOTE: Lux's tags represent the lux-cli version, which may differ from the lux-lua version
+    tag = "v0.3.14";
+    hash = "sha256-gkUj3eeN0GnHM5sN4SKM/nHeBKe9ifrkg8TZRvA7FlM=";
+  };
+
+  buildAndTestSubdir = "lux-lua";
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ luaFeature ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-2bFVF4X4OpWwbxAjTr0orCLQNHKSO/koyeTXtD6d76M=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnupg
+    gpgme
+    libgit2
+    libgpg-error
+    lua
+    openssl
+  ];
+
+  # lux-lua checks are broken right now (https://github.com/nvim-neorocks/lux/pull/616)
+  doCheck = false;
+  useNextest = true;
+  nativeCheckInputs = [
+    lua
+    nix
+  ];
+
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBSSH2_SYS_USE_PKG_CONFIG = 1;
+    LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
+  };
+
+  installPhase =
+    let
+      libExt = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      mkdir -p $out/${luaVersionDir}
+      ls target/release
+      install -T -v target/*/release/liblux_lua${libExt} $out/${luaVersionDir}/lux.so
+    '';
+
+  cargoTestFlags = "--lib"; # Disable impure integration tests
+
+  meta = {
+    description = "Lua API for the Lux package manager";
+    homepage = "https://nvim-neorocks.github.io/";
+    changelog = "https://github.com/nvim-neorocks/lux/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mrcjkb
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index d4f2bad4a867..d28301530344 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -711,6 +711,8 @@ in
     };
   });
 
+  lux-lua = final.callPackage ./lux-lua.nix { inherit lua; };
+
   lz-n = prev.lz-n.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
     nativeCheckInputs = [
