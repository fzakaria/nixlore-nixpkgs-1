From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: fix psycopg dependency
Date: Tue, 24 Oct 2023 16:28:14 +0000
Message-ID: <263168.rc1370495298@nixpkgs.nixlore.dev>
In-Reply-To: <263168.rc1370438463@nixpkgs.nixlore.dev>
References: <263168@nixpkgs.nixlore.dev> <263168.rc1370438463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263168#discussion_r1370495298
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/generic.nix b/pkgs/servers/web-apps/netbox/generic.nix
> @@ -57,7 +57,7 @@
>          markdown-include
>          netaddr
>          pillow
> -        psycopg2
> +        psycopg

@xanderio you can run them with `NIXPKGS_ALLOW_INSECURE=1 nix build --impure '.#nixosTests.netbox_3_5'` if you have flakes enabled.

Without flakes enabled, you can do `NIXPKGS_ALLOW_INSECURE=1 nix-build -A 'nixosTests.netbox_3_5'`

And the same for the migration test.
