From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lovely-injector: init at 0.6.0
Date: Sat, 31 Aug 2024 12:53:35 +0000
Message-ID: <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
In-Reply-To: <338610@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610/commits/1f9c0c6655afb5a170b856ea09ef22da0119aea4
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lovely-injector/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/lo/lovely-injector/package.nix

diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
new file mode 100644
index 000000000000..e680cb7e25b0
--- /dev/null
+++ b/pkgs/by-name/lo/lovely-injector/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+let
+  version = "0.6.0";
+  lovelyInjector = fetchFromGitHub {
+    owner = "vgskye";
+    repo = "lovely-injector";
+    rev = "3224915f4d47b557c34b5012797cf92d4cc629af";
+    hash = "sha256-fzkuuu6pmvqeJa7qlX8jhtCLC4oYRLUm1hqHTRiYEX8=";
+  };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "lovely-injector";
+  inherit version;
+  src = lovelyInjector;
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Mkmj+ENdUge1V1cVAQOV2K01sYKEyhxTse0f5o6H6Xc=";
+  # no tests
+  doCheck = false;
+  # lovely-injector depends on nightly rust features
+  env.RUSTC_BOOTSTRAP = 1;
+
+  meta = {
+    description = "Runtime lua injector for games built with LÖVE";
+    longDescription = ''
+      Lovely is a lua injector which embeds code into a LÖVE 2d game at runtime.
+      Unlike executable patchers, mods can be installed, updated, and removed over and over again without requiring a partial or total game reinstallation.
+      This is accomplished through in-process lua API detouring and an easy to use (and distribute) patch system.
+    '';
+    license = lib.licenses.mit;
+    homepage = "https://github.com/ethangreen-dev/lovely-injector";
+    downloadPage = "https://github.com/ethangreen-dev/lovely-injector/releases";
+    maintainers = [ lib.maintainers.antipatico ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
