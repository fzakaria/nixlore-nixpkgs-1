From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Sat, 06 Jan 2024 21:15:13 +0000
Message-ID: <274418.rc1443856977@nixpkgs.nixlore.dev>
In-Reply-To: <274418.rc1441068595@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev> <274418.rc1441068595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#discussion_r1443856977
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -31,15 +31,13 @@ in
> [...]
>          description = mdDoc ''
>            Frp configuration, for configuration options
> -          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_legacy_full.ini)
> -          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_legacy_full.ini) on github.
> +          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_full_example.toml)
> +          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_full_example.toml) on github.
>          '';
>          example = literalExpression ''

Ah sorry, not like that. You'll have to remove the `''`s around as well, so that the example is just an attrset.

```nix
example = {
  serverAddr = "x.x.x.x";
  serverPort = 7000;
};
```
