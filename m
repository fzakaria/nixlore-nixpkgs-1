From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt: fix shellcheck findings with enableStrictShellChecks enabled
Date: Fri, 18 Oct 2024 22:45:47 +0000
Message-ID: <349620.rc1807075305@nixpkgs.nixlore.dev>
In-Reply-To: <349620.rc1807072128@nixpkgs.nixlore.dev>
References: <349620@nixpkgs.nixlore.dev> <349620.rc1807072128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349620#discussion_r1807075305
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -426,9 +426,11 @@ in
> [...]
>              libvirt/nwfilter/*.xml );
>          do
> -            mkdir -p /var/lib/$(dirname $i) -m 755
> -            if [ ! -e /var/lib/$i ]; then
> -              cp -pd ${cfg.package}/var/lib/$i /var/lib/$i
> +            # Intended behavior
> +            # shellcheck disable=SC2174
> +            mkdir -p "/var/lib/$(dirname "$i")" -m 755

Yes, but the for loop includes files that are two folders deep. I thought about rewriting this code using `install` perhaps.
