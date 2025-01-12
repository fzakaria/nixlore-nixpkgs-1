From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: add support for amshan
Date: Sun, 12 Jan 2025 23:41:31 +0000
Message-ID: <355055.rc1912567891@nixpkgs.nixlore.dev>
In-Reply-To: <355055.patch.3978e1f7b149@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev> <355055.patch.3978e1f7b149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055#discussion_r1912567891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amshan/default.nix b/pkgs/development/python-modules/amshan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    construct
> +    paho-mqtt
> +    pyserial-asyncio
> +  ];

```suggestion
  build-system = [
    setuptools
  ];

  dependencies = [
    construct
    paho-mqtt
    pyserial-asyncio
  ];
```

New lingo, wheel is generally not required,
