From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 13 Aug 2024 10:30:42 +0000
Message-ID: <307528.rc1715062669@nixpkgs.nixlore.dev>
In-Reply-To: <307528.rc1714491776@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev> <307528.rc1714491776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#discussion_r1715062669
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -254,5 +276,62 @@ in
> [...]
> +
> +    boot.initrd.systemd = {
> +      additionalUpstreamUnits = [
> +        "systemd-tmpfiles-setup-dev.service"
> +        "systemd-tmpfiles-setup.service"
> +      ];
> +      # make sure all the /dev nodes are set up
> +      services.systemd-tmpfiles-setup-dev.wantedBy = ["sysinit.target"];

~~Hmm, I can't see how. Am I missing something?~~
~~https://github.com/systemd/systemd/blob/v256.4/units/sysinit.target~~

Ah I see, it's defined in [meson.build](https://github.com/systemd/systemd/blob/v256.4/units/meson.build#L678-L685)
