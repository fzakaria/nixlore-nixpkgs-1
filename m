From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.9.8 -> 3.9.9
Date: Wed, 16 Oct 2024 06:34:15 +0000
Message-ID: <348864.c2415848888@nixpkgs.nixlore.dev>
In-Reply-To: <348864@nixpkgs.nixlore.dev>
References: <348864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348864#issuecomment-2415848888
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 348864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
>     * microsoft-identity-broker

It's a hash mismatch of a .deb file which also happen on the base branch:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A microsoft-identity-broker
these 2 derivations will be built:
  /nix/store/wz10p968qgwnax383ahyalsb7iwqmi0q-microsoft-identity-broker_2.0.1_amd64.deb.drv
  /nix/store/adyap53k7xm8l266sfrvnd57yf95yjf5-microsoft-identity-broker-2.0.1.drv
this path will be fetched (0.24 MiB download, 0.27 MiB unpacked):
  /nix/store/sxlv9s1q909h9fskwbi8rrld2zf6r7g5-jnr-posix-3.1.18
copying path '/nix/store/sxlv9s1q909h9fskwbi8rrld2zf6r7g5-jnr-posix-3.1.18' from 'https://cache.nixos.org'...
building '/nix/store/wz10p968qgwnax383ahyalsb7iwqmi0q-microsoft-identity-broker_2.0.1_amd64.deb.drv'...

trying https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_2.0.1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 80.4M  100 80.4M    0     0  43.0M      0  0:00:01  0:00:01 --:--:-- 43.0M
error: hash mismatch in fixed-output derivation '/nix/store/wz10p968qgwnax383ahyalsb7iwqmi0q-microsoft-identity-broker_2.0.1_amd64.deb.drv':
         specified: sha256-O9zbImSWMrRsaOozj5PsCRvQ3UsaJzLfoTohmLZvLkM=
            got:    sha256-I4Q6ucT6ps8/QGiQTNbMXcKxq6UMcuwJ0Prcqvov56M=
error: 1 dependencies of derivation '/nix/store/adyap53k7xm8l266sfrvnd57yf95yjf5-microsoft-identity-broker-2.0.1.drv' failed to build
```
