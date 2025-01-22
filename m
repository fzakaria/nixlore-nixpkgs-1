From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPackageOption: add defaultText option
Date: Wed, 22 Jan 2025 19:40:04 +0000
Message-ID: <375424.rc1925868763@nixpkgs.nixlore.dev>
In-Reply-To: <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
References: <375424@nixpkgs.nixlore.dev> <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375424#discussion_r1925868763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -311,19 +311,20 @@ rec {
> [...]
>          extraDescription ? "",
>          pkgsText ? "pkgs"
>        }:
>        let
>          name' = if isList name then last name else name;
>          default' = if isList default then default else [ default ];
> -        defaultText = concatStringsSep "." default';
> +        defaultText' = concatStringsSep "." default';

Off-topic:

I'd open a PR, but it'd conflict with this one.

```suggestion
        defaultText' = showAttrPath "." default';
```
