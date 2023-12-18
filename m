From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Mon, 18 Dec 2023 22:32:20 +0000
Message-ID: <275281.rc1430713862@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1430713862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,94 @@
> [...]
> +        type = with lib.types;
> +          attrsOf
> +            (nullOr
> +              (oneOf [
> +                str
> +                bool
> +                int
> +              ]));

```suggestion
        type = with lib.types; attrsOf (nullOr (oneOf [ str bool int ]));
```
even if this is slightly less readable, we usually write it into one or a few lines
