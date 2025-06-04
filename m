From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/patroni: assert on conflicts with postgresql.dataDir
Date: Wed, 04 Jun 2025 08:32:01 +0000
Message-ID: <413776.rc2126013035@nixpkgs.nixlore.dev>
In-Reply-To: <413776.patch.8ec582950f4f@nixpkgs.nixlore.dev>
References: <413776@nixpkgs.nixlore.dev> <413776.patch.8ec582950f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413776#discussion_r2126013035
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -175,6 +175,21 @@ in
> [...]
> +        assertion =
> +          !(
> +            cfg.enable
> +            && config.services.postgresql.enable
> +            && cfg.postgresqlDataDir == config.services.postgresql.dataDir
> +          );
> +        message = ''
> +          Both services.patroni and services.postresql are enabled and

```suggestion
          Both services.patroni and services.postgresql are enabled and
```
