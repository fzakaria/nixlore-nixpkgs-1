From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/printers: fix empty ppdOptions
Date: Sun, 25 Feb 2024 10:49:57 +0000
Message-ID: <290240.rc1501794026@nixpkgs.nixlore.dev>
In-Reply-To: <290240.patch.a52e27d4f637@nixpkgs.nixlore.dev>
References: <290240@nixpkgs.nixlore.dev> <290240.patch.a52e27d4f637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290240#discussion_r1501794026
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -2,18 +2,24 @@
> [...]
> +      L = p.location;
> +    } // optionalAttrs (p.description != null) {
> +      D = p.description;
> +    } // optionalAttrs (p.ppdOptions != {}) {
> +      o = mapAttrsToList (name: value: "'${name}'='${value}'") p.ppdOptions;
> +    });
> +  in ''
> +    ${pkgs.cups}/bin/lpadmin ${args}

```suggestion
    ${pkgs.cups}/bin/lpadmin ${args} -E
```
You can move `-E` here, as we're adding it unconditionally. This way we avoid the crazy "enable encryption" interpretation.
