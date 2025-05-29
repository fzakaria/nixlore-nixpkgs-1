From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Thu, 29 May 2025 14:02:30 +0000
Message-ID: <299542.rc2114047741@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2114047741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -43,10 +71,15 @@ in
>    };
>  
>    config = {
> -    rawTestDerivation =
> +    rawTestDerivation = hostPkgs.stdenv.mkDerivation (
> +      # TODO: make mkDerivation accept a trivial functor as a function
> +      a: config.rawTestDerivationArg a

After https://github.com/NixOS/nixpkgs/pull/411760,

```suggestion
      onfig.rawTestDerivationArg
```
