From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron_bin variants still have issues finding lib*GL
Date: Fri, 08 Dec 2023 21:28:57 +0000
Message-ID: <272912.c1847864297@nixpkgs.nixlore.dev>
In-Reply-To: <272912@nixpkgs.nixlore.dev>
References: <272912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272912#issuecomment-1847864297
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be triggered by the libANGLE library:
https://github.com/google/angle/blob/f57ab75f096956a7b803b249bbafecfc89995456/src/libANGLE/renderer/gl/glx/FunctionsGLX.cpp#L147-L152

Specifically I believe the file `libexec/electron/libGLESv2.so` needs to have its rpath patched so it can find the following libraries:
```console
❯ readelf -p .rodata /nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libGLESv2.so | grep "\.so"
  [ 12117]  libvulkan.so
  [ 12124]  libpci.so
  [ 37781]  libpci.so.3
  [ 3849a]  libvulkan.so.1
  [ 384a9]  libGL.so.1
  [ 384b4]  libEGL.so.1
  [ 4cd9d]  Could not dlopen libGL.so.1: 
```

One thing I noticed is that that `LD_DEBUG` doesn't show any search path before `init` for these libraries. That leads me to believe that electron dynamically resolves the absolute path before calling `dlload`, ignoring any environment variables or rpath changes in the process.

We can fix this by either ensuring all the libraries included are properly patched, or perhaps replacing them with symlinks to nix-specific loaders like `libglvnd` or `libvulkan`. But I'm not sure if these libraries include additional functionality that chrome depends on.
