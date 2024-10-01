From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Tue, 01 Oct 2024 14:45:39 +0000
Message-ID: <322815.rc1783000626@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1783000626
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,363 @@
> [...]
> +
> +            Example: `wss://api.mymint.org`.
> +          '';
> +        }
> +      ]) eachFedimintd
> +    );
> +
> +    networking.firewall.allowedTCPPorts = flatten (

Slightly more efficient since you know the list nesting only is one layer deep. Same for `assertions` maybe.

```suggestion
    networking.firewall.allowedTCPPorts = concatLists (
```
