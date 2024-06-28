From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Fri, 28 Jun 2024 16:49:59 +0000
Message-ID: <299309.rc1659022308@nixpkgs.nixlore.dev>
In-Reply-To: <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1659022308
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -156,18 +155,12 @@ let
> [...]
>              server = {
> -              host = mkOption {
> +              address = mkOption {
>                  type = types.str;
> -                default = "localhost";
> -                example = "0.0.0.0";
> +                default = "tcp://:9091/";
> +                example = "unix:///var/run/authelia.sock";

```suggestion
                example = "unix:///var/run/authelia.sock?path=authelia&umask=0117";
```
this is how I'm running it. I think that's useful as an example, because it shows how to do socket permissions, and in particular, how to translate the `path` setting.
