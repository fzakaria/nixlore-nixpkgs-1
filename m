From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sun, 04 Jan 2026 22:22:10 +0000
Message-ID: <416720.rc2659969291@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2659817229@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2659817229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2659969291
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

As for `services.resolved -> systemd.resolved`, I don't really have an opinion on that. Though it does beg the same question about `services.timesyncd`, `(boot.initrd.)services.udev`, `services.journald`, `services.logind`, and `services.homed`. So I'm inclined to say let's leave it unless we're willing to move all of these, in which case let's just do that in a separate big PR.
