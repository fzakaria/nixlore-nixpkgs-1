From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: allow int and float in environment variables
Date: Sun, 28 Jan 2024 18:43:42 +0000
Message-ID: <276818.rc1468917888@nixpkgs.nixlore.dev>
In-Reply-To: <276818.patch.c5371710de5d@nixpkgs.nixlore.dev>
References: <276818@nixpkgs.nixlore.dev> <276818.patch.c5371710de5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276818#discussion_r1468917888
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -42,8 +42,8 @@ in
>          strings.  The latter is concatenated, interspersed with colon
>          characters.
>        '';
> -      type = with types; attrsOf (oneOf [ (listOf str) str path ]);
> -      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else "${v}");
> +      type = with types; attrsOf (oneOf [ (listOf (oneOf [ float int str ])) float int str path ]);
> +      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" (map toString v) else toString v);

```suggestion
      apply = mapAttrs (n: v: if isList v then concatMapStringsSep ":" toString v else toString v);
```
