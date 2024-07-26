From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 22:48:46 +0000
Message-ID: <326623.rc1693662390@nixpkgs.nixlore.dev>
In-Reply-To: <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693662390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
> [...]
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +      etc = let
> +        genConfig = name: options: {
> +          "openvpn3/${name}".source = json.generate name options;
> +        };
> +      in (genConfig "netcfg.json" cfg.netcfg.settings)
> +      // (genConfig "log-service.json" cfg.log-service.settings);

```suggestion
      etc = {
        "openvpn3/netcfg.json".source = json.generate "netcfg.json" cfg.netcfg.settings;
        "openvpn3/log-service.json".source = json.generate "log-service.json" cfg.log-service.settings;
      };
```
I don't think we gain anything by the extra complexity here
