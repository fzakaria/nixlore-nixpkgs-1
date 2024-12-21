From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sat, 21 Dec 2024 14:35:56 +0000
Message-ID: <323231.rc1894638712@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1894638712
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,585 @@
> [...]
> +      '';
> +      apply =
> +        srcs:
> +        optionalString (srcs != [ ]) (
> +          pkgs.runCommand "stash-${kind}"
> +            {
> +              inherit srcs;
> +              buildInputs = [ pkgs.yq-go ];

```suggestion
              nativeBuildInputs = [ pkgs.yq-go ];
```
Used at build time.
