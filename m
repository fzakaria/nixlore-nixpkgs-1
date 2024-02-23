From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Fri, 23 Feb 2024 12:50:39 +0000
Message-ID: <289593.rc1500616175@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1500616175
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,77 @@ import ./make-test-python.nix {
> [...]
> +          /run
> +          /run/systemd
> +          /run/systemd/incoming
> +          /sys
> +          /tmp
> +          /usr
> +          /var
> +          /var/tmp

This is enforced by systemd [when `DynamicUser=true`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=):
> If DynamicUser= is enabled, RemoveIPC= and PrivateTmp= are implied (and cannot be turned off).

If need be it can still be disabled with:
```
InaccessiblePaths= [ "-+/tmp" "-+/var/tmp" ];
```
Should I add an option to control that?
