From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 27 Aug 2025 09:27:54 +0000
Message-ID: <393287.c3227463432@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3227463432
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @digitalrane Thanks, I performed another test, and this time I got an argument complaint.
>
> ```
> ** xen-dom0
> cleaning /boot/limine/xen
> Traceback (most recent call last):
>   File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 630, in <module>
>     main()
>     ~~~~^^
>   File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 619, in main
>     install_bootloader()
>     ~~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 416, in install_bootloader
>     last_gen_boot_spec = bootjson_to_bootspec(last_gen_json)
>   File "/nix/store/lhnid4i1rc95mr875kbc3rnhbirbx21n-limine-install.py", line 135, in bootjson_to_bootspec
>     return BootSpec(
>         **bootjson['org.nixos.bootspec.v1'],
>         specialisations=specialisations,
>         xen=xen,
>     )
> TypeError: BootSpec.__init__() got an unexpected keyword argument 'xen'
> Failed to install bootloader
> Error while activating new configuration.
> ```
I've re-re-based this now and fixed up the few lines which were eaten in the last rebase (the missing XenBootSpec definition and field). I've re-run this against my test host and the configuration is generating cleanly now:
```
# NixOS boot entries start here
/+NixOS default profile
//Generation 4 with Xen 4.20.1
comment: Xen 4.20.1 NixOS Xantusia 25.11.20250827.fea7ed5 (Linux 6.12.42), built on 2025-08-27 19:15:07
protocol: multiboot
path: boot():/limine/xen/4/boot-xen-4.20.1#9038fe0c8b8a025bd54901a8642d8f6ed5dd83c7e178c06c85ac20aa66574e304fdfc9ab7f268e1290368fafc948b26d89fa0fb22f3abcaaa242b6f2b2b23d31
cmdline: -- iommu=off dom0_mem=4096M dom0_max_vcpus=4 console=com1,vga com1=115200,8n1 loglvl=all guest_loglvl=all
module_path: boot():/limine/kernels/bgp69j6xqngd3npvl5hhzp88iaz1vr4i-linux-6.12.42-bzImage#c7d74747e3017225c82cf449e64cd57c0bd78bc4feb1d800edd5346bba1a2481c0e02748637fb5988457059cbca97959af0f9863387ec540a34ec1730fd09e7a
module_string: -- init=/nix/store/2awllwis0lbrc5n6ix950d3nxbylqc7d-nixos-system-amunet-25.11.20250827.fea7ed5/init console=hvc0 earlyprintk=xen nomodeset root=fstab loglevel=4 lsm=landlock,yama,bpf
module_path: boot():/limine/kernels/w9d8fwgb0g6y9nka10a08lj4q1f0rl5f-initrd-linux-6.12.42-initrd#ca4d0f6ff0ae2be27b1e180e7c1d4dc4d416f7085d757d41c5a19cc8201f9beedc9a2c360805619794f15ae5c6f2ed33bccfd24742b8463478f300919f517483
//Generation 4
protocol: linux
comment: NixOS Xantusia 25.11.20250827.fea7ed5 (Linux 6.12.42), built on 2025-08-27 19:15:07
kernel_path: boot():/limine/kernels/bgp69j6xqngd3npvl5hhzp88iaz1vr4i-linux-6.12.42-bzImage#c7d74747e3017225c82cf449e64cd57c0bd78bc4feb1d800edd5346bba1a2481c0e02748637fb5988457059cbca97959af0f9863387ec540a34ec1730fd09e7a
cmdline: init=/nix/store/2awllwis0lbrc5n6ix950d3nxbylqc7d-nixos-system-amunet-25.11.20250827.fea7ed5/init console=hvc0 earlyprintk=xen nomodeset root=fstab loglevel=4 lsm=landlock,yama,bpf
module_path: boot():/limine/kernels/w9d8fwgb0g6y9nka10a08lj4q1f0rl5f-initrd-linux-6.12.42-initrd#ca4d0f6ff0ae2be27b1e180e7c1d4dc4d416f7085d757d41c5a19cc8201f9beedc9a2c360805619794f15ae5c6f2ed33bccfd24742b8463478f300919f517483
```
Please feel free to use the latest commits on the branch to re-test if you like @hehongbo - thanks for testing this previously!
