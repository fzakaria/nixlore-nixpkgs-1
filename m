From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sat, 02 Mar 2024 23:24:50 +0000
Message-ID: <292472.rc1510103642@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1510101452@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1510101452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1510103642
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -0,0 +1,153 @@
> [...]
> +        static.wait_until_succeeds("cat /etc/resolv.conf | grep -q '10.10.10.10'")
> +        static.wait_until_fails("cat /etc/resolv.conf | grep -q '192.168.1.1'")
> +      '';
> +    };
> +    # wireguard = {
> +    # };
> +    # dispatcherScripts = {
> +    # };

that's still to be implemented, which I plan to do before the pr gets merged but I think everything else is ready for review.
