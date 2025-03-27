From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 16:29:15 +0000
Message-ID: <393287.rc2017065986@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2016745024@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2016745024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017065986
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -122,18 +131,72 @@ class BootSpec:
> [...]
>      initrd: str | None = None
>      initrdSecrets: str | None = None
>  
> -
>  def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
>      specialisations = bootjson['org.nixos.specialisation.v1']
>      specialisations = {k: bootjson_to_bootspec(v) for k, v in specialisations.items()}
> +    xen = bootjson['org.xenproject.bootspec.v1']

On Nixpkgs `master`, the Bootspec extension is defined in lines 696 to 701.
https://github.com/NixOS/nixpkgs/blob/25125c6e6b12df85d808dbfac34d6e4dd1efd589/nixos/modules/virtualisation/xen-dom0.nix#L696-L701
It looks like this on the final `boot.json`:
```json
{
  "org.nixos.bootspec.v1": {
    "options": "...",
  },
  "org.xenproject.bootspec.v1": {
    "xen": "/nix/store/i3zlvw18m2irqnpdfx70ql754k9mfddb-xen-4.20.0-boot/boot/xen-4.20.0.efi",
    "xenParams": [
      "vga=ask",
      "loglvl=all",
      "guest_loglvl=all",
      "dom0_mem=4096M",
      "dom0_max_vcpus=1"
    ]
  }
}
```

On this PR, they are defined in lines 745 to 752:
https://github.com/NixOS/nixpkgs/blob/4ef68765dcdec1edf28ab62b971a4d64f4f15ddb/nixos/modules/virtualisation/xen-dom0.nix#L745-L752
