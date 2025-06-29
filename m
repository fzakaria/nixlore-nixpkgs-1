From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sun, 29 Jun 2025 02:18:54 +0000
Message-ID: <393287.c3016232374@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3016232374
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@digitalrane Thanks, I performed another test, and this time I got an argument complaint.
```
** xen-dom0
cleaning /boot/limine/xen
Traceback (most recent call last):
  File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 630, in <module>
    main()
    ~~~~^^
  File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 619, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 416, in install_bootloader
    last_gen_boot_spec = bootjson_to_bootspec(last_gen_json)
  File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 135, in bootjson_to_bootspec
    return BootSpec(
        **bootjson['org.nixos.bootspec.v1'],
        specialisations=specialisations,
        xen=xen,
    )
TypeError: BootSpec.__init__() got an unexpected keyword argument 'xen'
Failed to install bootloader
Error while activating new configuration.
```
