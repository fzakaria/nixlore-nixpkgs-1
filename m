From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/uki: init
Date: Mon, 22 Jan 2024 14:01:30 +0000
Message-ID: <282086.rc1461905593@nixpkgs.nixlore.dev>
In-Reply-To: <282086.rc1461815314@nixpkgs.nixlore.dev>
References: <282086@nixpkgs.nixlore.dev> <282086.rc1461815314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282086#discussion_r1461905593
X-GitHub-Login: nikstur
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

I optimized this for image based updates because UKIs are not really well suited for the normal Nix generation model. That's why we came up with our own stub in Lanzaboote. 

The naming follows the examples from [sysupdate.d](https://www.freedesktop.org/software/systemd/man/latest/sysupdate.d.html) which I believe is pretty sensible (and works well with our repart builder) for any image based updater, not only sysupdate. The kernel name, conversely, would not be a good identifier for image based updates because it doesn't identify any interesting property for the image.

I personally find the `unsiged/signed` thing a little weird because it's not consistent. We don't do this for systemd-boot or any other artifact.
