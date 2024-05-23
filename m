From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Thu, 23 May 2024 00:30:16 +0000
Message-ID: <304322.rc1610814256@nixpkgs.nixlore.dev>
In-Reply-To: <304322.rc1609722174@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev> <304322.rc1609722174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#discussion_r1610814256
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -126,60 +140,87 @@ in
> [...]
> +        # https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf
> +        "resolv.conf".source = "/run/systemd/resolve/stub-resolv.conf";
> +      } // optionalAttrs dnsmasqResolve {
> +        "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
> +      };
> +
> +      # If networkmanager is enabled, ask it to interface with resolved.
> +      networking.networkmanager.dns = "systemd-resolved";

@flokli I'm confused. That line is not in this PR. It's a pre-existing line and it's there to configure networkmanager in stage 2. It's not for this at all.
