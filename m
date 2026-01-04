From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sun, 04 Jan 2026 19:15:28 +0000
Message-ID: <416720.rc2659869210@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2659817229@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2659817229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2659869210
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,177 @@
> [...]
> +        "tcp"
> +        "udp"
> +      ]
> +    ))
> +    (assertValueOneOf "ReadEtcHosts" boolValues)
> +    (assertValueOneOf "ResolveUnicastSingleLabel" boolValues)
> +    (assertInt "StaleRetentionSec")
> +  ];

Ah, cool, thanks for taking a look!

I would like to note that systemd resolved seems more "stable" than the full interface of `networkd`, so it likely wouldn't have the same maintenance burden here? Can't really say for sure.

Just to clarify, it seems your preferred option is just allowing completely unvalidated freeform values for settings? More generally, is `checkUnitConfig` considered a bad idea?

Seems sensible to me, though a shame to lose eval checking. Just want to be sure I not misinterpreting your feedback!

Oh, and while a systemd expert of nixpkgs is taking a look, thoughts on https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2658952994, moving from `services.resolved` to `systemd.resolved`? 

Thanks again for taking a look!
