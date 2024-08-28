From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 12:45:28 +0000
Message-ID: <333390.rc1734611544@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734611544
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +                  "no"
> +                else if v == null then
> +                  "none"
> +                else
> +                  v
> +              );
> +          } "=";
> +      } cfg.settings;

```suggestion
      etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings
```
