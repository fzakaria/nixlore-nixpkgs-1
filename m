From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 04 May 2025 18:13:21 +0000
Message-ID: <404158.rc2072676242@nixpkgs.nixlore.dev>
In-Reply-To: <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2072676242
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  passthru = {
> +    inherit frontend;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/MDeLuise/plant-it/releases/tag/${version}";
> +    description = "Self-hosted, open source gardening companion app.";

```suggestion
    description = "Self-hosted gardening companion application";
```
Please review the [requirements](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description) for the `meta.description` attribute. The suggestion is only my personal take at it; feel free to rewrite it yourself, or merely remove the period. Since the license will be displayed in [s.n.o](https://search.nixos.org) and most other consumers of `meta`, saying it's open source in the description is redundant.
