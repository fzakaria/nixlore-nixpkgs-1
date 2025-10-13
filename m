From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 13 Oct 2025 09:39:29 +0000
Message-ID: <341129.rc2425723715@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2425723715
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,66 @@
> [...]
> +        "xen_hcd"
> +        "xenfs"
> +      ];
> +    };
> +
> +    # Don't run ntpd, since we should get the correct time from Dom0.
> +    services.timesyncd.enable = false;
> +  };

@ElvishJerricco: Is it okay if this runs in the graphical ISO? The modules shouldn't do anything outside of a domU, but I don't know about `timesyncd`.
