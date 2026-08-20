From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 20 Aug 2026 00:07:22 +0000
Message-ID: <379637.rc3817664979@nixpkgs.nixlore.dev>
In-Reply-To: <379637.rc3817463082@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.rc3817463082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817664979
X-GitHub-Login: ShamrockLee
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

Addressed.
