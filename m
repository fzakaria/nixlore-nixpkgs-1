From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:11:40 +0000
Message-ID: <322815.rc1656947877@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656947877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +            {
> +              description = "Fedimint Server";
> +              documentation = [ "https://github.com/fedimint/fedimint/" ];
> +              wantedBy = [ "multi-user.target" ];
> +              environment = lib.mkMerge ([
> +                {
> +                  FM_BIND_P2P = "${cfg.p2p.bind}:${builtins.toString cfg.p2p.port}";
> +                  FM_BIND_API = "${cfg.api.bind}:${builtins.toString cfg.api.port}";

```suggestion
                  FM_BIND_P2P = "${cfg.p2p.bind}:${toString cfg.p2p.port}";
                  FM_BIND_API = "${cfg.api.bind}:${toString cfg.api.port}";
```
