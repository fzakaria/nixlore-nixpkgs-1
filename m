From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 07:05:57 +0000
Message-ID: <411966.rc2113351625@nixpkgs.nixlore.dev>
In-Reply-To: <411966.patch.6ca1ec94f5d6@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev> <411966.patch.6ca1ec94f5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#discussion_r2113351625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -49,6 +49,10 @@ let
>        stdenvNoCC,
>        testers,
>  
> +      # Block size
> +      blockSizeKb ? null,
> +      walBlockSizeKb ? null,

I strongly believe users need to look at the docs before enabling those. By *not* giving the unit as part of the argument name, we'd encourage that. More generally, if we'd expose more of those `with` options, we'd want consistent naming.

Also, let's use the same casing as upstream, so:

```suggestion
      # Block size
      # Changing the block size will break on-disk database compatibility. See:
      # https://www.postgresql.org/docs/current/install-make.html#CONFIGURE-OPTION-WITH-BLOCKSIZE
      withBlocksize ? null,
      withWalBlocksize ? null,
```

(also prefixed with `with` to avoid potentially conflicts - what if a package named blocksize is created?)
