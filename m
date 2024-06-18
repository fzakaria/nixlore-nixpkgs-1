From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Tue, 18 Jun 2024 03:29:14 +0000
Message-ID: <300418.rc1643697214@nixpkgs.nixlore.dev>
In-Reply-To: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.patch.213121951d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1643697214
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -58,6 +62,25 @@ in
> [...]
> +        default = null;
> +        example = "192.168.1.1";
> +        description = lib.mdDoc ''
> +          Specifies the addresses on which the xrdp daemon listens. Null means all addresses.
> +          Will be cid for vsock mode.
> +        '';
> +      };
> +

Might be out of scope for this PR, but xrdp supports [multiple listeners](https://github.com/neutrinolabs/xrdp/pull/1366) so this could probably be turned into a list of `{ transportMode, address }` attrsets.
