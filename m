From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Tue, 01 Oct 2024 14:39:29 +0000
Message-ID: <322815.rc1782990366@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1782990366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,363 @@
> [...]
> +      })
> +    ) eachFedimintd;
> +
> +    users.groups = mapAttrs' (fedimintdName: cfg: (nameValuePair "${cfg.group}" { })) eachFedimintd;
> +
> +    services.nginx.virtualHosts = mapAttrs' (
> +      fedimintdName: cfg:
> +      (nameValuePair cfg.api.fqdn (

This is a bit of an interesting trap. Further up, you allow the `fqdn` to be `null`, presumably to be able to set a conditional default. But there's a quirk in the nix language where if it's given `null` as a key in an attrset, it will silently delete that attribute.
```
nix-repl> { "hello" = 1; }
{ hello = 1; }

nix-repl> { ${null} = 1; }
{ }
```
This could mean that people who unknowingly forget to set `fqdn` suddenly doesn't find their nginx entries, despite explicitly setting `nginx.enable`.

I think the best way to fix this, is to set `fqdn`s type to `types.str` (and also `url`), not allowing null values, and setting a conditional default in `config`. That way, the module system will complain if you haven't set the value during eval. This is also more semantically correct, as `null` isn't really a valid value if you want the service to work (if I have understood correctly at least).
```nix
options.<...> = {
  fqdn = mkOption {
    type = types.str; # no null
    example = "api.myfedimint.com";
    description = "Public domain of the API address of the reverse proxy/tls terminator.";
  };
  url = mkOption {
    type = types.str; # no null
    # no default
    description = ''
      Public URL of the API address of the reverse proxy/tls terminator. Usually starting with `wss://`.
      Typically you want to override `fqdn` instead.
    '';
  };
};

config = {
  # note: no need for the url assertions anymore.

  services.fedimintd = mapAttrs (name: value: {
    api.url = lib.mkIf (value.p2p.url != null) (lib.mkDefault "fedimint://${value.p2p.fqdn}");
    p2p.url = lib.mkIf (value.api.url != null) (lib.mkDefault "wss://${value.api.fqdn}");
  }) eachFedimintd;
};
```
I'm not certain this doesn't lead to infinite recursion. It might be better to drop the magic defaults and let people do the magic themselves.
