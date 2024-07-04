From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.autoprefixer: Migrate from node-packages
Date: Thu, 04 Jul 2024 04:54:26 +0000
Message-ID: <322503.rc1665117931@nixpkgs.nixlore.dev>
In-Reply-To: <322503.patch.88ca48b76aa6@nixpkgs.nixlore.dev>
References: <322503@nixpkgs.nixlore.dev> <322503.patch.88ca48b76aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322503#discussion_r1665117931
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-sGcqM87xR9XTL/MUO7fGpI1cPK7EgJNpeYwBmqVNB6I=";
> +  };
> +
> +  installPhase = ''
> +    mkdir $out

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir $out
```
