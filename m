From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Wed, 29 Nov 2023 14:00:01 +0000
Message-ID: <270467.rc1409324376@nixpkgs.nixlore.dev>
In-Reply-To: <270467.patch.24d9151d1516@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev> <270467.patch.24d9151d1516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#discussion_r1409324376
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -150,6 +150,14 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

`openFirewall` should default to `false`.

> For example, enabling a module should not open firewall ports by default.[^1]

[^1]: https://github.com/NixOS/nixpkgs/blob/1382337b866618a7914d36afbc5014fc66404574/nixos/README.md#new-modules

There are only very few exceptions to this.
