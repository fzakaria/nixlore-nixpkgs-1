From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{sysctl,caddy}: improvements for `net.core.wmem_max`
Date: Fri, 15 Dec 2023 00:48:08 +0000
Message-ID: <274110.rc1427441223@nixpkgs.nixlore.dev>
In-Reply-To: <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
References: <274110@nixpkgs.nixlore.dev> <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274110#discussion_r1427441223
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -21,19 +21,27 @@ in
>    options = {
>  
>      boot.kernel.sysctl = mkOption {
> -      type = types.submodule {
> +      type = let
> +        highestValueType = types.nullOr types.ints.unsigned // {

It may be better to factor out `types.nullOr`.

```suggestion
        highestValueType = types.ints.unsigned // {
```
