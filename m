From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Fri, 29 Mar 2024 00:33:29 +0000
Message-ID: <292472.rc1543899085@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1543899085
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -0,0 +1,169 @@
> [...]
> +        start_all()
> +        router.wait_for_unit("network-online.target")
> +        dynamic.wait_for_unit("NetworkManager.service")
> +        static.wait_for_unit("NetworkManager.service")
> +
> +        dynamic.wait_until_succeeds("cat /etc/resolv.conf | grep -q '192.168.1.1'")
> +        static.wait_until_succeeds("cat /etc/resolv.conf | grep -q '10.10.10.10'")
> +        static.wait_until_fails("cat /etc/resolv.conf | grep -q '192.168.1.1'")

this is a good start but can we also test end to end that DNS actually can resolve something in a zone on that box? something like `getent hosts some-local-zone` or so maybe.

(i mayy have been traumatized by the time that i had a computer with no /etc/resolv.conf and it actually worked perfectly except that gpg and golang were broken for ignoring NSS)
