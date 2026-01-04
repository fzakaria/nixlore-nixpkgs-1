From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sun, 04 Jan 2026 17:36:13 +0000
Message-ID: <416720.rc2659817229@nixpkgs.nixlore.dev>
In-Reply-To: <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2659817229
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

I am strongly against this eval-time checking. This has been a consistent problem in the networkd module, where we're frequently out of date with the latest valid options / values. Ideally, systemd would provide tools that can check the validity of config files like this at build time so that we can use upstream tools instead of duplicating their logic ourselves. In the absence of such tooling, I think it's better to expect the user to be aware of the validity of the options they use than to expect us to adequately keep up with new options and values over time.
