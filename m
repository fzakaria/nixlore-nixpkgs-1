From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Sat, 27 Apr 2024 05:05:30 +0000
Message-ID: <307143.c2080365570@nixpkgs.nixlore.dev>
In-Reply-To: <307143@nixpkgs.nixlore.dev>
References: <307143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307143#issuecomment-2080365570
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff from #289999:

```diff
diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
index 76df36a1288a..34312c412511 100644
--- a/pkgs/tools/virtualization/ovftool/default.nix
+++ b/pkgs/tools/virtualization/ovftool/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
   ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
   postUnpack = ''
-    # The linux package wraps ofvtool.bin with ovftool. Wrapping
+    # The linux package wraps ovftool.bin with ovftool. Wrapping
     # below in installPhase.
     # Rename to ovftool on install for all systems to ovftool
     if [[ -f ovftool.bin ]]; then
@@ -127,6 +127,7 @@ stdenv.mkDerivation {
     # Place the binary and those dirs in libexec.
     install -m 755 -d "$out/libexec"
     install -m 755 -t "$out/libexec" ovftool
+    [ -f ovftool.bin ] && install -m 755 -t "$out/libexec" ovftool.bin
     install -m 644 -t "$out/libexec" icudt44l.dat
 
     # Install other libexec resources that need to be relative to the `ovftool`
@@ -171,7 +172,7 @@ stdenv.mkDerivation {
 
     # Patches for ovftool binary
     change_args+=(-change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib)
-    change_args+=(-change /usr/lib/libc++.1.dylib ${stdenv.cc.libcxx.cxxabi}/lib/libc++.1.dylib)
+    change_args+=(-change /usr/lib/libc++.1.dylib ${stdenv.cc.libcxx}/lib/libc++.1.dylib)
     change_args+=(-change /usr/lib/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib)
     change_args+=(-change /usr/lib/libxml2.2.dylib ${libxml2}/lib/libxml2.2.dylib)
     change_args+=(-change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib)
```
