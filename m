From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 15:15:17 +0000
Message-ID: <284507.rc1486326288@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1485694106@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1485694106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486326288
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -84,6 +84,8 @@ in
>        } // optionalAttrs cfg.enableSuid {
>          enableSuid = true;
>          starterSuidPath = "/run/wrappers/bin/${cfg.package.projectName}-suid";
> +      } // optionalAttrs (cfg.enableNvidia && !cfg.package.supports-cdi) {
> +        enableNvidiaContainerCli = true;

All CDI specs written to the static or dynamic directories are additive. I don't see the point in an `enable` option for CDI, because even if `cdi.enable = false`, if a container runtime honors the CDI spec will interpret the files in `/etc/cdi` and `/var/run/cdi`.

When Docker 25 is the minimum available version at nixpkgs, it's a matter of who and how a component writes to the CDI well-known directories, because all runtimes by default honor CDI: there's no point in doing `cdi.enable = false`.

I think having `cdi.static` and `cdi.dynamic` is a good balance:

- `cdi.static`: users can provide their own configuration for hardware that don't support dynamic generation; it's interesting because it rules out syntax mistakes in the JSON file.

- `cdi.dynamic`: hardware like nvidia-container-toolkit that allow the dynamic generation. Multiple providers can be supported for different (or even the same) type of hardware.

Also, mix and match of static and dynamic configurations is perfectly possible, and I think it makes everything more organized, as one could do:

```nix
cdi = {
  static = {
   provider-a = builtins.fromJSON ''
     ...
   '';
   provider-b = builtins.fromJSON ''
     ...
   '';
  };
  dynamic = {
    nvidia.enable = true;
    future-provider.enable = true;
  };
}
```

I think this is probably the best balance from a user perspective.
