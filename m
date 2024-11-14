From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: add option defaultEditor to automatically set $EDITOR
Date: Thu, 14 Nov 2024 17:09:35 +0000
Message-ID: <330325.rc1842606584@nixpkgs.nixlore.dev>
In-Reply-To: <330325.patch.fec4819fd37d@nixpkgs.nixlore.dev>
References: <330325@nixpkgs.nixlore.dev> <330325.patch.fec4819fd37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330325#discussion_r1842606584
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,6 +32,12 @@ in
>          default = true;
>          description = "Whether to enable syntax highlight for various languages.";
>        };
> +
> +      defaultEditor = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;

```suggestion
        default = true;
```

and remove `EDITOR = lib.mkDefault "nano";` in `nixos/modules/programs/environment.nix`
