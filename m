From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Fri, 25 Jul 2025 17:24:06 +0000
Message-ID: <424775.c3119609380@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3119609380
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected without `--first-parent` to:

```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
832e521ef9bd5e28934511b64ce6ab0da62d8996
abe472daf38b1cead85e77cca94b1b867fa26b00
4f3fd5b70e2fb50670f11e1da9d6310dcaf3f667
f37801034aed8b67c485444b49589f419901a264
318b8c61bdacb3e5c190c5ab3a7acdfecf8cf8dc
a4d355342976e9e9823fb94f133bc43ebec9da5b
24cd08426a07616f036b270643b0538e44b37123
a924c0eb95c787a36e5c5e9ad61f6fc8541882b8
b0d26fa2cdd3c8a5d298f94e3e0d19218b85c0c7
Keine binäre Suche mehr möglich!
```

The likely cause here is 24cd08426a07616f036b270643b0538e44b37123 which enables `__structuredAttrs` for Lix. I disabled it for now when unneeded to fix the static build. But I will debug this further so that hopefully `__structuredAttrs` can be enabled unconditionally again (and maybe also separate debug info for static builds, which I don't know why it was disabled in the first place).
