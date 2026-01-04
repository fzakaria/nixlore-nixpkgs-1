From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sun, 04 Jan 2026 22:17:40 +0000
Message-ID: <416720.rc2659966616@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2659817229@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2659817229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2659966616
X-GitHub-Login: ElvishJerricco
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

Right, doing the validation ourselves in nixpkgs is what I'm saying is problematic. We really need to push upstream to create config validation tools, like `udevadm verify`. Even though `resolved.conf` doesn't often change, it's still doomed to diverge from whatever we have in nixpkgs eventually.
