From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Fri, 11 Oct 2024 00:55:02 +0000
Message-ID: <344327.rc1796280679@nixpkgs.nixlore.dev>
In-Reply-To: <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1796280679
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +            description = ''
> +              The title of the boot menu entry.
> +            '';
> +          };
> +
> +          sortKey = mkOption {
> +            type = types.str;
> +            default = "o_windows_${config._module.args.name}";

Nit: FYI:

```suggestion
      type = types.attrsOf (types.submodule ({ config, name, ... }: {
        options = {
          efiDeviceHandle = mkOption {
            type = types.str;
            example = "HD1b3";
            description = ''
              The device handle of the EFI System Partition (ESP) where the Windows bootloader is
              located. This is the device handle that the EDK2 UEFI Shell uses to load the
              bootloader.

              To find this handle, follow these steps:
              1. Set {option}`boot.loader.systemd-boot.edk2-uefi-shell.enable` to `true`
              2. Run `nixos-rebuild boot`
              3. Reboot and select "EDK2 UEFI Shell" from the systemd-boot menu
              4. Run `map -c` to list all consistent device handles
              5. For each device handle (for example, `HD0c1`), run `ls HD0c1:\EFI`
              6. If the output contains the directory `Microsoft`, you might have found the correct device handle
              7. Run `HD0c1:\EFI\Microsoft\Boot\Bootmgfw.efi` to check if Windows boots correctly
              8. If it does, this device handle is the one you need (in this example, `HD0c1`)

              This option is required, there is no useful default.
            '';
          };

          title = mkOption {
            type = types.str;
            example = "Michaelsoft Binbows";
            default = "Windows ${name}";
            defaultText = ''attribute name of this entry, prefixed with "Windows "'';
            description = ''
              The title of the boot menu entry.
            '';
          };

          sortKey = mkOption {
            type = types.str;
            default = "o_windows_${name}";
```
