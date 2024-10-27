From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 27 Oct 2024 19:44:29 +0000
Message-ID: <351734.rc1818168395@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.e32457af0c9d@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.e32457af0c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1818168395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
> @@ -15,4 +15,4 @@ setuptoolsRustSetup() {
>      export CARGO_TARGET_@cargoLinkerVar@_LINKER=@targetLinker@
>  }
>  
> -preConfigureHooks+=(setuptoolsRustSetup)
> +appendToVar preConfigureHooks setuptoolsRustSetup

I don't think we should change any of the `*Hooks`. They use `+=(..)` across all nixpkgs:

```
% grep -r 'Hooks+=(' pkgs | wc -l
175
% grep -r 'Hooks+="' pkgs | wc -l
0
```

So change `*Phases` yes, change `*Hooks` no.
