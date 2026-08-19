From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Wed, 19 Aug 2026 22:42:16 +0000
Message-ID: <379637.rc3817249674@nixpkgs.nixlore.dev>
In-Reply-To: <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817249674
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

This silently drops `pre`/`postCheck` when `pre`/`postInstallCheck` are also defined.

IMO, such a conflict should either throw an error or try to be clever (e.g. concatLines)
