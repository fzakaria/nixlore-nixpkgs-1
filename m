From: "quinneden" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] krunkit: init at 0.2.1
Date: Sun, 15 Jun 2025 05:07:28 +0000
Message-ID: <416870.patch.4d5d18c4f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <416870@nixpkgs.nixlore.dev>
References: <416870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416870/commits/4d5d18c4f7a07e0cbc6426faf1324370bc40ee9e
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krunkit/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/kr/krunkit/package.nix

diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
new file mode 100644
index 000000000000..775aa4fced22
--- /dev/null
+++ b/pkgs/by-name/kr/krunkit/package.nix
@@ -0,0 +1,65 @@
+{
+  cargo,
+  darwin,
+  pkg-config,
+  rustc,
+  stdenv,
+  fetchFromGitHub,
+  libepoxy,
+  libkrun-efi,
+  rustPlatform,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "krunkit";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "krunkit";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iOd4UjmSrVuJPvWwP8GV2DWYsTWAXAXguXK4VxiDOko=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-9a76zZQqYoEVhh2rAysMLKA+dfjhtAFx5qXQkyCA8d0=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    darwin.sigtool
+    pkg-config
+    rustc
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    libepoxy
+    libkrun-efi
+  ];
+
+  makeFlags = [
+    "LIBKRUN_EFI=${libkrun-efi}/lib/libkrun-efi.dylib"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  dontStrip = true;
+
+  postFixup = ''
+    install_name_tool -change libkrun-efi.dylib ${libkrun-efi}/lib/libkrun-efi.dylib \
+      $out/bin/krunkit
+    codesign --force --sign - --entitlements ${finalAttrs.src}/krunkit.entitlements \
+      $out/bin/krunkit
+  '';
+
+  meta = with lib; {
+    description = "Launch configurable virtual machines with libkrun";
+    homepage = "https://github.com/containers/krunkit";
+    license = licenses.asl20;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with maintainers; [ quinneden ];
+  };
+})
