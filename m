From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats: fix infinite recursion when validating config
Date: Thu, 13 Mar 2025 10:34:54 +0000
Message-ID: <389440.rc1993231348@nixpkgs.nixlore.dev>
In-Reply-To: <389440.patch.6e11c0bf79f6@nixpkgs.nixlore.dev>
References: <389440@nixpkgs.nixlore.dev> <389440.patch.6e11c0bf79f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389440#discussion_r1993231348
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -22,8 +22,8 @@ let
>            nativeBuildInputs = [ nats-server ];
>          }
>          ''
> -          nats-server --config "${configFile}" -t
> -          ln -s "${configFile}" "$out"
> +          nats-server --config "${unvalidatedConfigFile}" -t
> +          ln -s "${unvalidatedConfigFile}" "$out"

looking at the lambda itself, it seems to expect a file argument to be passed to it. so either we can use that or just remove it.
```suggestion
          nats-server --config "${file}" -t
          ln -s "${file}" "$out"
```
