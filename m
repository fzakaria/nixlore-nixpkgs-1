From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Replace testTarget with testTargets
Date: Mon, 10 Feb 2025 22:00:50 +0000
Message-ID: <306283.rc1949959335@nixpkgs.nixlore.dev>
In-Reply-To: <306283.patch.9f22e12deadf@nixpkgs.nixlore.dev>
References: <306283@nixpkgs.nixlore.dev> <306283.patch.9f22e12deadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306283#discussion_r1949959335
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -701,7 +701,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Not running the "example" test because it requires a binary from lsps test
>    # suite which is not part of the output of lsp.
> -  lsp-test = overrideCabal (old: { testTarget = "tests func-test"; }) super.lsp-test;
> +  lsp-test = overrideCabal (old: { testTargets = [ "tests func-test" ]; }) super.lsp-test;

```suggestion
  lsp-test = overrideCabal (old: { testTargets = [ "tests" "func-test" ]; }) super.lsp-test;
```
