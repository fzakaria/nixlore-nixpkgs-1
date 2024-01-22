From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/uki: init
Date: Mon, 22 Jan 2024 12:48:21 +0000
Message-ID: <282086.rc1461815314@nixpkgs.nixlore.dev>
In-Reply-To: <282086.patch.985bafa5fc9e@nixpkgs.nixlore.dev>
References: <282086@nixpkgs.nixlore.dev> <282086.patch.985bafa5fc9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282086#discussion_r1461815314
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
> @@ -0,0 +1,85 @@
> [...]
> +      in
> +      name + versionInfix + ".efi";
> +
> +    system.build.uki = pkgs.runCommand config.system.boot.loader.ukiFile { } ''
> +      mkdir -p $out
> +      ${pkgs.buildPackages.systemdUkify}/lib/systemd/ukify build \
> +        --config=${ukifyConfig} \
> +        --output="$out/${config.system.boot.loader.ukiFile}"

Why deviate from the `ukify` default of having the `--output` be `${Linux}.{signed/unsigned}.efi` ?

> The output filename. If not specified, the name of the LINUX argument, with the suffix ".unsigned.efi" or ".signed.efi" will be used, depending on whether signing for SecureBoot was performed.

I'm wondering if us coming up with a naming convention here is confusing. It's probably the  task of the bootloader entry install hook to rename these to the right name?
