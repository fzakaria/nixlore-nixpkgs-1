From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 18:21:01 +0000
Message-ID: <372979.rc1996074473@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1995854283@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1995854283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1996074473
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -628,7 +628,11 @@ in
>        systemd.managerEnvironment = {
>          # Doesn't contain systemd itself - everything works so it seems to use the compiled-in value for its tools
>          # util-linux is needed for the main fsck utility wrapping the fs-specific ones
> -        PATH = lib.makeBinPath (config.system.fsPackages ++ [cfg.package.util-linux]);
> +        PATH = lib.makeBinPath (
> +          config.system.fsPackages
> +          ++ [cfg.package.util-linux]
> +          ++ lib.optional config.services.openssh.enable config.services.openssh.package

We could (and I kind of think maybe we should?) patch this:

https://github.com/systemd/systemd/blob/3a15daf4402ba2e35c27f21339e987d89f4f8a97/src/ssh-generator/ssh-generator.c#L463
