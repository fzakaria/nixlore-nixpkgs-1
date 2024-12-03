From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Tue, 03 Dec 2024 00:04:55 +0000
Message-ID: <350069.c2513231381@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2513231381
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not using callPackage anywhere within my configs.

How are you accessing the package? I'm just simply adding the package.nix to my configuration and using callPackage on it

From your log file:
```
Dec 02 17:38:10 puppypc wivrn-server[6262]: ERROR [read_user_configuration] Invalid configuration file: invalid codec value auto
Dec 02 17:38:10 puppypc wivrn-server[6262]:  WARN [fill_defaults] nvidia GPU detected, but nvenc support not compiled
```
I don't think "auto" is a supported value for the encoder and codec. Just remove those lines to use auto.
It also says you don't have nvenc support compiled (You probably are aware already) but that shouldn't stop it from working if the config is set to auto. Try removing the encoder and codec lines and see if that works at all
