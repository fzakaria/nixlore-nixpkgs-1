From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Wed, 11 Sep 2024 10:36:29 +0000
Message-ID: <341129.rc1753994328@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc1753385271@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc1753385271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r1753994328
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,18 +1,90 @@
> [...]
> +        "drm_xen_front"
> +        "xen_kbdfront"
> +        "xen_tpmfront"
> +        "snd_xen_front"
> +        "xenfs"
> +        "9pnet_xen"
> +      ];
> +    };

Yeah, they're useful for any Xen guest, I presume. I imagine whoever is maintaining the `xe-guest-utilities` package/module would include these in that module as well.

But to be totally fair, since the rust tools are supposed to replace `xe-guest-utilities`, I don't think we're losing much on not supporting them. I'm even considering just opening a PR to remove them, as they're unmaintained and not really part of vanilla Xen.
