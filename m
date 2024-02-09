From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 09:17:46 +0000
Message-ID: <282022.rc1484057475@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1484057475
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -329,6 +331,18 @@ in
> [...]
> +        '';
> +      }
> +      {
> +        assertion = config.boot.initrd.gptAutoRoot.enable -> config.boot.loader.systemd-boot.enable;
> +        message = ''
> +          'boot.initrd.gptAutoRoot.enable' requires systemd-boot.
> +        '';
> +      }

This is not the case if booting from a UKI with systemd-stub, where it will take care of setting up the EFI variables for the root disk: https://www.freedesktop.org/software/systemd/man/latest/systemd-stub.html#LoaderDevicePartUUID
