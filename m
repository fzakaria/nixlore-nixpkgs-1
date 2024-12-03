From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{gnome,pantheon,cinnamon,budgie}: Standardize notExcluded
Date: Tue, 03 Dec 2024 17:06:01 +0000
Message-ID: <360817.rc1868099002@nixpkgs.nixlore.dev>
In-Reply-To: <360817.patch.4ceb6ecb9ed4@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev> <360817.patch.4ceb6ecb9ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817#discussion_r1868099002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -343,6 +343,25 @@ utils = rec {
> [...]
> +       enableByPackageName nautilus [ file-roller totem ]
> +       => true
> +  */
> +  enableByPackageName = package: packagesToDisable:
> +    let
> +      namesToDisable = map getName packagesToDisable;
> +    in
> +      elem (getName package) namesToDisable;

Ugh, should be:

```suggestion
      !elem (getName package) namesToDisable;
```

I really need find time to test it properly.
