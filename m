From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Sun, 01 Jun 2025 18:59:29 +0000
Message-ID: <412998.rc2119450556@nixpkgs.nixlore.dev>
In-Reply-To: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2119450556
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "-X main.version=v${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.version}"
> +    "-X main.date=1970-01-01"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

`with lib;` obscures where variables come from and introduce unintuitive scoping rules. It's best to avoid it and prefix variables explicitly 

```suggestion
  meta = {
```
