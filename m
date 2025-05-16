From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Fri, 16 May 2025 09:11:28 +0000
Message-ID: <405944.c2886125016@nixpkgs.nixlore.dev>
In-Reply-To: <405944@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#issuecomment-2886125016
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On [`aarch64-darwin`](https://logs.ofborg.org/?key=nixos/nixpkgs.405944&attempt_id=8aed46ac-f7d7-4516-b4a9-0851bf8b318a), the `telegram-desktop` fails to build:
```
/private/tmp/nix-build-telegram-desktop-unwrapped-5.14.2.drv-0/source/Telegram/lib_crl/crl/crl_time.h:11:10: fatal error: 'cstdint' file not found
```

That isn't my fault, right? I don't see a `brokenPlatforms` or whatever in the derivation, but it seems like [hydra is skipping darwin builds anyways](https://hydra.nixos.org/eval/1815263?filter=telegram-desktop&compare=1815236&full=#tabs-still-succeed)... I wonder how come OfBorg doesn't...

~~Edit: maybe add `boost` to `buildInputs` on darwin?~~ Boost is already in `buildInputs`, investigating...
