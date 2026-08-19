From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Wed, 19 Aug 2026 23:22:49 +0000
Message-ID: <379637.rc3817463082@nixpkgs.nixlore.dev>
In-Reply-To: <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817463082
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -440,11 +442,19 @@ lib.extendMkDerivation {
> [...]
> -      installCheckPhase = attrs.checkPhase;
> +      ${if attrs ? installCheckPhase || attrs ? checkPhase then "installCheckPhase" else null} =
> +        lib.replaceStrings
> +          [ "runHook preCheck\n" "runHook postCheck\n" ]
> +          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
> +          attrs.checkPhase or ""
> +        + attrs.installCheckPhase or "";
> +    }

stray `}`?

```suggestion
```
