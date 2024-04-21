From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocfft: fix build
Date: Sun, 21 Apr 2024 03:29:22 +0000
Message-ID: <305664.patch.73367dcc4da7@nixpkgs.nixlore.dev>
In-Reply-To: <305664@nixpkgs.nixlore.dev>
References: <305664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305664/commits/73367dcc4da7c06e68a1a7ec8e18c111045a141e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 05acf86478d3..241023fe77f9 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -111,6 +111,11 @@ in stdenv.mkDerivation (finalAttrs: {
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipcc.bat DESTINATION bin)" "" \
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
 
+    # Workaround to Cmake 3.29.1, which removed PACKAGE_PREFIX_DIR.
+    # Remove after https://github.com/NixOS/nixpkgs/pull/304111 lands in master
+    substituteInPlace hipamd/hip-config-amd.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/include" '${placeholder "out"}/include'
+
     substituteInPlace hipamd/src/hip_embed_pch.sh \
       --replace "\''$LLVM_DIR/bin/clang" "${clang}/bin/clang"
   '';
