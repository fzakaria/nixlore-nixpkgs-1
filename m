From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Wed, 17 Apr 2024 21:52:25 +0000
Message-ID: <292472.rc1569592721@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1569592721
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -0,0 +1,169 @@
> [...]
> +            ipv6.addresses = "fd00:1234:5678:1::42/64";
> +            ipv6.gateway = "fd00:1234:5678:1::1";
> +          };
> +        };
> +      };
> +      testScript = ''
> +        start_all()
> +        router.wait_for_unit("network-online.target")

```suggestion
        router.systemctl("start network-online.target")
        router.wait_for_unit("network-online.target")
```
