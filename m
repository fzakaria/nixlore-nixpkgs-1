From: "Giancarlo Bonvenuto" <giancarlo.bonvenuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] (zephyr-sdk): (init 0.16.8)
Date: Sat, 10 Aug 2024 18:56:06 +0000
Message-ID: <333752.patch.d51780f9f465@nixpkgs.nixlore.dev>
In-Reply-To: <333752@nixpkgs.nixlore.dev>
References: <333752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333752/commits/d51780f9f4658beaa036f1828677fc2fb9bc2119
X-GitHub-Login: gBonvenuto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zephyr-sdk/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ze/zephyr-sdk/package.nix

diff --git a/pkgs/by-name/ze/zephyr-sdk/package.nix b/pkgs/by-name/ze/zephyr-sdk/package.nix
new file mode 100644
index 000000000000..ec176cf11b67
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr-sdk/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenvNoCC
+, fetchurl
+, cacert
+, which
+, wget
+, cmake
+, lib
+, system ? builtins.currentSystem
+  }:
+  let
+    pname = "zephyr-sdk";
+    version = "0.16.8";
+    system_fixup = { x86_64-linux = "linux-x86_64"; aarch64-linux = "linux-aarch64"; x86_64-darwin = "macos-x86_64"; aarch64-darwin = "macos-aarch64";};
+    url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/${pname}-${version}_${system_fixup.${system}}.tar.xz";
+  in
+    stdenvNoCC.mkDerivation{
+      inherit pname version;
+      src = fetchurl { inherit url; sha256 = "0smwgpzikdd1yxj1nw815qg6imfynjwql7pcy6m2ci8yfl940knb";};
+      sourceRoot = ".";
+      nativeBuildInputs = [ cacert which wget cmake ];
+      dontUseCmakeConfigure = true;
+
+      # Zephyr SDK contains multiple patched packages
+      # maybe in the future we should use nixpkgs with patches
+      # instead
+      buildPhase = ''
+          bash ${pname}-${version}/setup.sh -t all
+      '';
+
+      installPhase = ''
+          mkdir -p $out
+          mv $name $out/
+      '';
+
+      meta = with lib; {
+        description = "Software Develpment Kit for Zephyr RTOS";
+        longDescription = "The Zephyr Software Development Kit (SDK) includes the toolchains for all supported target architectures as well as the host tools, such as QEMU and OpenOCD, for testing and debugging the Zephyr RTOS.";
+        homepage = "https://github.com/zephyrproject-rtos/sdk-ng";
+        licence = licences.asl20;
+        platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+        maintainers = [{
+          email = "giancarlo.bonvenuto@gmail.com";
+          github = "gBonvenuto";
+        githubId = 25495557;
+        name = "Giancarlo Bonvenuto";
+        }];
+      };
+
+    }
