From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 22:57:15 +0000
Message-ID: <348171.c2558636310@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558636310
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `pyamdgpuinfo`: yeah, it hardcodes `libdrm` path as `/usr/include/libdrm` in https://github.com/mark9064/pyamdgpuinfo/blob/master/setup.py#L12 to make it somehow work on `FHS`-compatible linux distributions.

I don't know much about `setup.py` to pake a proper fix. Maybe it has a nice way to pass `pkg-config` values there too? Otherwise substituting that path with a patch below worked for me as:

```diff
--- a.nix.orig  2024-12-22 22:49:43.969278788 +0000
+++ a.nix       2024-12-22 22:56:13.865793775 +0000
@@ -28,6 +28,11 @@
     libdrm.dev
   ];

+  postPatch = ''
+    # does not use `pkg-config --cflags libdrm` :(
+    substituteInPlace setup.py --replace-fail "/usr/include/libdrm" "${libdrm.dev}/include/libdrm"
+  '';
+
   # Set include path for compilation
   # CFLAGS = "-I${libdrm.dev}/include/libdrm"; # Uncomment this line to fix compilation error

```
