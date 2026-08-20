From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 20 Aug 2026 00:04:41 +0000
Message-ID: <379637.rc3817654698@nixpkgs.nixlore.dev>
In-Reply-To: <379637.rc3817249674@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.rc3817249674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817654698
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

Latest failure is essentially complaining about `null + ""`.

I think we want something like:
```nix
concatStringsSep "\n" (
  filter isString [
    (attrs.postCheck or null)
    (attrs.postInstallCheck or null)
  ]
)
```
