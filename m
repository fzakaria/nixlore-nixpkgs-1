From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Thu, 23 May 2024 00:31:57 +0000
Message-ID: <304322.rc1610815127@nixpkgs.nixlore.dev>
In-Reply-To: <304322.rc1609722174@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev> <304322.rc1609722174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#discussion_r1610815127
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

@flokli oh I see. I had "Hide whitespace" on in github. That part of the diff is from the re-indent commit. It's just a whitespace change. The line is there for stage 2 purposes and is unchanged.
