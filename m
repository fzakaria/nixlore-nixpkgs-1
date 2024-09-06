From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 06 Sep 2024 15:16:17 +0000
Message-ID: <338181.rc1747288980@nixpkgs.nixlore.dev>
In-Reply-To: <338181.patch.94d970d3e07d@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev> <338181.patch.94d970d3e07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#discussion_r1747288980
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -16,7 +16,7 @@ in
>      boot.tmp = {
>        cleanOnBoot = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = true;

```suggestion
        default = lib.versionAtLeast config.system.stateVersion "24.11";
        defaultText = literalExpression "`true` if stateVersion is at least 24.11";
```
