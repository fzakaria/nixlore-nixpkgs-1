From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Wed, 19 Aug 2026 23:27:07 +0000
Message-ID: <379637.rc3817480938@nixpkgs.nixlore.dev>
In-Reply-To: <379637.rc3817249674@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.rc3817249674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817480938
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -444,7 +446,17 @@ lib.extendMkDerivation {
> [...]
> +          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
> +          attrs.checkPhase;
> +    }
> +    // optionalAttrs (attrs ? preCheck) {
> +      preInstallCheck = attrs.preInstallCheck or attrs.preCheck;
> +    }
> +    // optionalAttrs (attrs ? postCheck) {
> +      postInstallCheck = attrs.postInstallCheck or attrs.postCheck;

Sounds reasonable.

Strictly speaking, there's no guarantee that the supplied `preCheck` will end with a `\n`, though. Especially if `""` strings are used instead of `'' ''`.

A robust solution would _"join with `"\n"` unless `hasSuffix "\n"` or `isEmpty`"_, but that could get messy quickly...
