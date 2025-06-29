From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Sun, 29 Jun 2025 09:35:18 +0000
Message-ID: <400381.rc2173678813@nixpkgs.nixlore.dev>
In-Reply-To: <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev> <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#discussion_r2173678813
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -197,8 +195,43 @@ let
> [...]
> +        )"
> +        if [ -z "$browser" ]; then
> +          browser="$(type -P xdg-open || true)"
> +          if [ -z "$browser" ]; then
> +            browser="${pkgs.w3m-nographics}/bin/w3m"
> +          fi
> +        fi
> +        exec "$browser" ${pkgs.nixpkgs-manual}/share/doc/nixpkgs/manual.html

```suggestion
        exec "$browser" ${pkgs.nixpkgs-manual}/share/doc/nixpkgs/index.html
```
All links lead to `index.html`, even ones in `manual.html`
