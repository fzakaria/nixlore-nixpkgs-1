From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 25 Jul 2024 01:23:25 +0000
Message-ID: <324911.rc1690668208@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1686399271@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1686399271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1690668208
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -101,7 +102,10 @@ def write_loader_conf(profile: str | None, generation: int, specialisation: str
>      with open(f"{LOADER_CONF}.tmp", 'w') as f:
>          if TIMEOUT != "":
>              f.write(f"timeout {TIMEOUT}\n")
> -        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
> +        if XEN_EFI == "1":
> +            f.write("default xen.conf\n")
> +        else:
> +            f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))

Update: I haven't forgotten about this, but after further investigation, it did turn out to be far less trivial than I had hoped.

Here's what we need to do:
1. Add a BootSpec extension with the path to `xen.efi` and a `list of string` with the dom0 `bootParams`.
    - There's one BootSpec `@dataclass` per generation. Most generations will point to the same `xen.efi` and have the same `bootParams`.
2. Copy all available `xen.efi`s to `/boot/EFI/nixos`. Their names (`xen-HASH.efi`) should be different than the .cfg files. We could be cheeky and name them `xen-generation-NUMBER.efi`, so they would (hopefully) automatically pick the appropriate `xen-generation-NUMBER.cfg`, allowing us to skip passing the `-cfg` systemd-boot entry option, but that is not an option, as it'd mean we'd need one `xen.efi` per generation, even when they have the same contents binary-wise. The solution is to instead base their hashes on the `$boot` output of the Xen package. ~~(or lobby the UEFI forum to use a filesystem that accepts symlinks)~~
3. Create `xen-generation-NUMBER.cfg`s in `/boot/EFI/nixos`. There is one per generation, and multiple generations will use the same `xen.efi`. Their syntax is exactly like this:
    ```ini
    [global]
    default=xen

    [xen]
    options=$bootParams
    kernel=$kernelName root=fstab init=$initForThisGeneration $kernelParams
    ramdisk=$initrdName
    ```
4. Create `xen-generation-NUMBER.conf`s: the systemd-boot entries. Their syntax is as follows:
    ```rc
    title title
    sort_key [1]
    efi bootspec.xen
    options -cfg=xen-generation-NUMBER.cfg
    ```
>[!NOTE]
>**[1]:** The ideal solution is to have something like:
>```
>Gen 2 (Xen) (default)
>Gen 2
>Gen 1 (Xen)
>Gen 1
>```
>But I have no idea how to use `sort_key` to do that.
5. Set the default to the latest Xen generation, and we're done!
