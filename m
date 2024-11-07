From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamctl: init at 0.9.5
Date: Thu, 07 Nov 2024 13:40:04 +0000
Message-ID: <347186.rc1832699485@nixpkgs.nixlore.dev>
In-Reply-To: <347186.patch.66c88b6bbeba@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev> <347186.patch.66c88b6bbeba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186#discussion_r1832699485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    gevent
> +    gevent-eventemitter
> +    protobuf
> +    pycryptodomex
> +    requests
> +    six
> +    vdf
> +  ];

```suggestion
  dependencies = [
    cachetools
    pycryptodomex
    requests
    six
    vdf
  ];
  
  optional-dependencies = {
    client = [
      gevent
      gevent-eventemitter
      protobuf
    ];
  };
```

https://github.com/ValvePython/steam/blob/dd147db07f6797b787633cb90a8e9222dcb8b2f2/setup.py#L16-L33
