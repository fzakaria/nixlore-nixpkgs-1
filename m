From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
Date: Sat, 17 May 2025 06:49:01 +0000
Message-ID: <382233.c2888150127@nixpkgs.nixlore.dev>
In-Reply-To: <382233@nixpkgs.nixlore.dev>
References: <382233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2888150127
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With
```nix
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableHardening = false;
  virtualisation.virtualbox.host.package = pkgs.virtualbox.overrideAttrs (oldAttrs: {
    postPatch =
      oldAttrs.postPatch
      + ''
        substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
        --replace-fail '"libGL.so.1"' '"${pkgs.libGL}/lib/libGL.so.1"'
      '';
```

I do get the same segault, `gdb` reporst the same problem:

```
Thread 25 "EMT" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffa93796c0 (LWP 131550)]
0x00007fff770d6ae0 in vmsvgaR3Init3DCaps(VGAState*, VGASTATER3*) () from /nix/store/dmw577f8w6sygw6yg6a4wc5d12m8dn31-virtualbox-7.1.6a/libexec/virtualbox/VBoxDD.so
```
