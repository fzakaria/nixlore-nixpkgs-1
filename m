From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 19 Oct 2025 01:51:09 +0000
Message-ID: <341129.rc2442717854@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2425723715@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2425723715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2442717854
X-GitHub-Login: hehongbo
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

I think the logic that disables `timesyncd` should also be removed. It's another piece of early implementation that Eelco left us, and it gives me a container vibe, where the hypervisor is used for isolation and the Dom0 and DomUs are managed by the same person. However, it's also possible that the DomU system is bought as a cloud server, in which case the user has no access to Dom0 and cannot always trust that the SA of Dom0 has provided a correct time or has NTP configured properly.
