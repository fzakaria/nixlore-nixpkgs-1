From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: add bash/zsh completion
Date: Wed, 26 Jun 2024 12:44:37 +0000
Message-ID: <322572.rc1654751473@nixpkgs.nixlore.dev>
In-Reply-To: <322572.patch.c82362110b76@nixpkgs.nixlore.dev>
References: <322572@nixpkgs.nixlore.dev> <322572.patch.c82362110b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322572#discussion_r1654751473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -17,6 +17,12 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X github.com/getsops/sops/v3/version.Version=${version}" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
```
