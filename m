From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt: fix shellcheck findings with enableStrictShellChecks enabled
Date: Tue, 12 Nov 2024 18:17:44 +0000
Message-ID: <349620.rc1838568530@nixpkgs.nixlore.dev>
In-Reply-To: <349620.rc1807072128@nixpkgs.nixlore.dev>
References: <349620@nixpkgs.nixlore.dev> <349620.rc1807072128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349620#discussion_r1838568530
X-GitHub-Login: SuperSandro2000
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

Let's do this another time
