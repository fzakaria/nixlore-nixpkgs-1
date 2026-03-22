From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscriptenPackages.zlib is broken again
Date: Sun, 22 Mar 2026 00:27:10 +0000
Message-ID: <339349.c4105008539@nixpkgs.nixlore.dev>
In-Reply-To: <339349@nixpkgs.nixlore.dev>
References: <339349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339349#issuecomment-4105008539
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue, the binaryen update is quite a diff (280 commits) https://github.com/WebAssembly/binaryen/compare/version_120_b...version_123, and not really sure what to look for.

However, investigating `> emcc: warning: object file output extension (.so) used for non-object output.  If you meant to build an object file please use -c, -r, or -shared [-Wemcc]` led to me checking out [these examples](https://emscripten.org/docs/compiling/Building-Projects.html#manually-using-emcc), and `-r` seemed the right fit.
Patching the `Makefile.in` seems to let the shared library build finish correctly, as `libz.so.1.3.1` is now a wasm binary module, instead of a javascript wrapper file.
running `node examplesh` also works

```patch
diff --git a/Makefile.in b/Makefile.in
--- a/Makefile.in
+++ b/Makefile.in
@@ -275,7 +275,7 @@ gzwrite.lo: $(SRCDIR)gzwrite.c


 placebo $(SHAREDLIBV): $(PIC_OBJS) libz.a
-       $(LDSHARED) $(SFLAGS) -o $@ $(PIC_OBJS) $(LDSHAREDLIBC) $(LDFLAGS)
+       $(LDSHARED) $(SFLAGS) -r -o $@ $(PIC_OBJS) $(LDSHAREDLIBC) $(LDFLAGS)
        rm -f $(SHAREDLIB) $(SHAREDLIBM)
        ln -s $@ $(SHAREDLIB)
        ln -s $@ $(SHAREDLIBM)
```
(patch **specifically for the emscripten-packages** derivation)
