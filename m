From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Tue, 29 Jul 2025 10:01:06 +0000
Message-ID: <363388.rc2239252625@nixpkgs.nixlore.dev>
In-Reply-To: <363388.patch.071a737afe8f@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.patch.071a737afe8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r2239252625
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +988,171 @@ optionalAttrs allowAliases aliases
> [...]
> +                  else if ((hasPrefix "{" v) && (hasSuffix "}" v)) then
> +                    removePrefix "{" (removeSuffix "}" v)
> +                  else
> +                    ''"${v}"''
> +                else if v == true then
> +                  1
> +                else if v == false then
> +                  0

```suggestion
                else if v then
                  1
                else if !v then
                  0
```
or will this break?
