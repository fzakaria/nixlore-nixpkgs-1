From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bitmagnet: init
Date: Sun, 25 Aug 2024 20:07:57 +0000
Message-ID: <337310.rc1730422826@nixpkgs.nixlore.dev>
In-Reply-To: <337310.patch.1afb6314f634@nixpkgs.nixlore.dev>
References: <337310@nixpkgs.nixlore.dev> <337310.patch.1afb6314f634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337310#discussion_r1730422826
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/bitmagnet.nix b/nixos/modules/services/torrent/bitmagnet.nix
> @@ -0,0 +1,185 @@
> [...]
> +    };
> +    systemd.services.bitmagnet = {
> +      enable = true;
> +      wantedBy = [ "multi-user.target" ];
> +      after = [
> +        "network.target"
> +      ] ++ optional cfg.useLocalPostgresDB "postgresql.service";
> +      requires = lib.optional cfg.useLocalPostgresDB "postgresql.service";

```suggestion
      requires = optional cfg.useLocalPostgresDB "postgresql.service";
```

since `optional` is already in scope
