From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 22:07:21 +0000
Message-ID: <386368.rc1978312309@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1978312309
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,378 @@
> [...]
> +
> +  kernel_path = boot_spec['org.nixos.bootspec.v1']['kernel']
> +  initrd_path = boot_spec['org.nixos.bootspec.v1'].get('initrd')
> +  initrd_secrets = boot_spec['org.nixos.bootspec.v1'].get('initrdSecrets')
> +  init_path = boot_spec['org.nixos.bootspec.v1']['init']
> +  kernel_params = ' '.join(boot_spec['org.nixos.bootspec.v1']['kernelParams'])
> +
> +  entry = config_entry(2, boot_spec['org.nixos.bootspec.v1']['toplevel'], f'Generation {gen}', boot_spec['org.nixos.bootspec.v1']['label'], kernel_path, kernel_params, init_path, initrd_path, initrd_secrets)

Both the current Grub and Systemd-boot scripts include the build date of the generation to the bootloader entries. Both of them get the information from `stat`ing the profile link, though the information is also available from `nix-env --list-generations`, and from the `registrationTime` field of `nix path-info --json`.

Limine could put it in either the entry label or the `comment`. It might also be worth keeping #366958 in mind, using a method that's compatible with `date` format specifiers.

P.S. There's a lot of repetition in this function with `boot_spec['org.nixos.bootspec.v1']` that could probably be factored out into its own local variable.
