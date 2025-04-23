From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
Date: Wed, 23 Apr 2025 03:49:21 +0000
Message-ID: <382233.c2822985398@nixpkgs.nixlore.dev>
In-Reply-To: <382233@nixpkgs.nixlore.dev>
References: <382233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2822985398
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file loads the library:

```c++
// src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp
    {
        static const char s_szLibGL[] = "libGL.so.1";
        rc = RTLdrLoadEx(s_szLibGL, &s_hGL, RTLDRLOAD_FLAGS_GLOBAL | RTLDRLOAD_FLAGS_NO_UNLOAD, NULL);
        if (RT_FAILURE(rc))
        {
            // here
            LogRel(("VMSVGA3d: failed to load %s: %Rrc\n", s_szLibGL, rc));
            s_hGL = NULL;
            return NULL;
        }
    }
```

```bash
$ grep libGL.so.1 *.so
/nix/store/vniy1y5n8g28c55y7788npwc4h09fh7c-gnugrep-3.11/bin/grep: VBoxDD.so: binary file matches
/nix/store/vniy1y5n8g28c55y7788npwc4h09fh7c-gnugrep-3.11/bin/grep: VBoxSVGA3D.so: binary file matches
```


This did not work:
```nix
  virtualisation.virtualbox.host.package = pkgs.virtualbox.overrideAttrs (oldAttrs: {
    postFixup = ''
      file=$out/libexec/virtualbox/VBoxDD.so
      patchelf --add-rpath ${pkgs.libGL}/lib $file
      file=$out/libexec/virtualbox/VBoxSVGA3D.so
      patchelf --add-rpath ${pkgs.libGL}/lib $file
   '';
  });
```
but this makes sense, because the actual loading happens in VBoxRT. However,


```nix
  ...
  postFixup = ''
   ...
      file=$out/libexec/virtualbox/VBoxRT.so
      patchelf --add-rpath ${pkgs.libGL}/lib $file
      patchelf --add-rpath ${pkgs.addDriverRunpath.driverLink}/lib $file
  '';
```

segfaults. With `gdb` and `strace` I get various hints but I have no clue what's going on.

From 2 gdb sessions:

```
Thread 24 "EMT" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffb12f86c0 (LWP 11187)]
0x00007ffff5d710b0 in RTLogRelGetDefaultInstanceEx ()
from /nix/store/vx7045pmsx1rx71k1lq4s3rkld2y1dj5-virtualbox-7.1.6a/libexec/virtualbox/VBoxRT.so
# ---------
Thread 26 "EMT" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffa92346c0 (LWP 13008)]
0x00007fff770d6ae0 in vmsvgaR3Init3DCaps(VGAState*, VGASTATER3*) ()
from /nix/store/vx7045pmsx1rx71k1lq4s3rkld2y1dj5-virtualbox-7.1.6a/libexec/virtualbox/VBoxDD.so
```
