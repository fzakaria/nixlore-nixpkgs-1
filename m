From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Tue, 06 Feb 2024 18:02:58 +0000
Message-ID: <286172.rc1480347056@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1480347056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -219,6 +250,34 @@ in {
> [...]
> +          type = types.nullOr types.path;
> +          default = null;
> +          description = ''
> +            Unix domain socket path to bind this listener to.
> +
> +            ::: {.note}
> +              This option is incompatible with {option}`bind_addresses`, {option}`port`, {option}`tls`
> +              and also does not support the `metrics` and `manhole` listener {option}`type`.

```suggestion
              and also does not support the `metrics` and `manhole` listener {option}`type`.
            :::
```
Those shouldn't be optional
