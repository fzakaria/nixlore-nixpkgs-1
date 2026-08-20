From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 20 Aug 2026 17:53:30 +0000
Message-ID: <379637.rc3824039962@nixpkgs.nixlore.dev>
In-Reply-To: <379637.rc3817249674@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.rc3817249674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3824039962
X-GitHub-Login: ShamrockLee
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

Addressed by appending a newline character whenever it is a non-empty string,
considering the possibility of an open backslash following by a newline character.
