From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/7]_apple-sdk:_don=E2=80=99t_bundle_various_bintools?=
Date: Sun, 26 Jan 2025 23:52:36 +0000
Message-ID: <377168.patch.95777fac27e9@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/95777fac27e9ccb1630001780cf4a73446a12f7c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren’t present in the bootstrap tools, and it seems better
to fix (or hack around) in Chromium builds and so on than adding
conditionals to this compatibility hack. Hopefully I won’t regret
trying this…
---
 pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
index 441b36698688..208b3e1af862 100644
--- a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
@@ -36,15 +36,5 @@ self: super: {
 
       mkdir -p "$out/usr/bin"
       ln -s '${xcbuild.xcrun}/bin/xcrun' "$out/usr/bin/xcrun"
-
-      # Include `libtool` in the toolchain, so `xcrun -find libtool` can find it without requiring `cctools.libtool`
-      # as a `nativeBuildInput`.
-      mkdir -p "$toolchainsPath/usr/bin"
-      ln -s '${cctools.libtool}/bin/${stdenv.cc.targetPrefix}libtool' "$toolchainsPath/usr/bin/libtool"
-
-      # Include additional binutils required by some packages (such as Chromium).
-      for tool in lipo nm otool size strip; do
-        ln -s '${darwin.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}'$tool "$toolchainsPath/usr/bin/$tool"
-      done
     '';
 }
