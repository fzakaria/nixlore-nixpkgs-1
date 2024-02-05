From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 08:31:23 +0000
Message-ID: <286172.rc1477819614@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1477819614
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -219,6 +227,34 @@ in {
> [...]
> +              This option is incompatible with {option}`bind_addresses`, {option}`port`, {option}`tls`
> +              and also does not support the `metrics` and `manhole` listener {option}`type`.
> +          '';
> +        };
> +
> +        mode = mkOption {
> +          type = types.nullOr (types.strMatching "^[0,2-7]{3,4}$");
> +          default = if path != null then "1660" else null;

```suggestion
          default = if config.path != null then "660" else null;
```

This should correctly set `null` as the mode when no `path` is configured.
