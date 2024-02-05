From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 16:10:39 +0000
Message-ID: <286172.rc1478496848@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478496848
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -234,17 +293,29 @@ in {
> [...]
>          };
>  
>          x_forwarded = mkOption {
>            type = types.bool;
> -          default = false;
> +          default = config.path != null;
> +          defaultText = ''
> +            Enabled, unless the listener is configured with a UNIX domain socket path

```suggestion
            Enabled if the listener is configured with a UNIX domain socket path
```
