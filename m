From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: Fix for justStaticExecutables
Date: Wed, 29 May 2024 00:12:21 +0000
Message-ID: <315464.rc1618015443@nixpkgs.nixlore.dev>
In-Reply-To: <315464@nixpkgs.nixlore.dev>
References: <315464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315464#discussion_r1618015443
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2151,6 +2151,14 @@ self: super: {
>    # Restrictive bounds on aeson
>    matrix-client = doJailbreak super.matrix-client;
>  
> +  cabal2nix = overrideCabal (old: {
> +    postInstall = ''
> +      ${old.postInstall or ""}
> +      remove-references-to -t ${self.hpack} "$out/bin/cabal2nix"
> +      remove-references-to -t ${self.distribution-nixpkgs} "$out/bin/hackage2nix"

I think it's nice to be explicit here, maybe even add a comment. The `data` output is absolutely required at runtime by hackage2nix.

```suggestion
      remove-references-to -t ${self.distribution-nixpkgs.out} "$out/bin/hackage2nix"
```
