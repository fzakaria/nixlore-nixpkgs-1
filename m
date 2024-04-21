From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages, rocmPackages_5
Date: Sun, 21 Apr 2024 02:59:06 +0000
Message-ID: <305641.c2067871463@nixpkgs.nixlore.dev>
In-Reply-To: <305641@nixpkgs.nixlore.dev>
References: <305641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2067871463
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround could be to apply this as patch: 
```diff
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -111,6 +111,9 @@ in stdenv.mkDerivation (finalAttrs: {
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipcc.bat DESTINATION bin)" "" \
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
 
+    substituteInPlace hipamd/hip-config-amd.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/include" '${placeholder "out"}/include'
+
     substituteInPlace hipamd/src/hip_embed_pch.sh \
       --replace "\''$LLVM_DIR/bin/clang" "${clang}/bin/clang"
   '';
```
