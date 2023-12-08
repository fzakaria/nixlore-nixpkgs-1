From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron_bin variants still have issues finding lib*GL
Date: Fri, 08 Dec 2023 21:41:36 +0000
Message-ID: <272912.c1847877119@nixpkgs.nixlore.dev>
In-Reply-To: <272912@nixpkgs.nixlore.dev>
References: <272912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272912#issuecomment-1847877119
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed behavior with `ltrace`:
```console
[pid 2901300] electron->dlopen("libpci.so.3", 1)                                                                                                              = 0x1c4c00064000
[pid 2901300] electron->dlopen("/nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libGLESv2.so", 1)                                = 0x1c4c00020c00
[pid 2901300] electron->dlopen("/nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libEGL.so", 1)                                   = 0x1c4c00021200
[pid 2901300] libEGL.so->dlopen("/nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libGLESv2.so", 2)                               = 0x1c4c00020c00
[pid 2901300] electron->dlopen("/nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libvulkan.so", 2)                                = nil
[pid 2901300] electron->dlopen("/nix/store/a1fi8rf3n8mkccnn38cw6nfq9xjj6jx1-electron-27.0.0/libexec/electron/libvulkan.so.1", 2)                              = 0x1c4c00021800
[pid 2901300] electron->dlopen("libX11.so.6", 1)                                                                                                              = 0x7fb74982b060
[pid 2901300] electron->dlopen("libX11-xcb.so.1", 1)                                                                                                          = 0x1c4c00064500
[pid 2901300] libGLESv2.so->dlopen("libGL.so.1", 2)                                                                                                           = nil
```
