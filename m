From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-derivation.nix: better error reporting for conflicting env attributes
Date: Tue, 06 Aug 2024 19:44:15 +0000
Message-ID: <332750.rc1706028720@nixpkgs.nixlore.dev>
In-Reply-To: <332750.patch.a74e5036409c@nixpkgs.nixlore.dev>
References: <332750@nixpkgs.nixlore.dev> <332750.patch.a74e5036409c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332750#discussion_r1706028720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -570,11 +570,14 @@ let
> [...]
> +      makeError = name: "  - ${name}: in `env`: ${prettyPrint env.${name}}; in derivation arguments: ${prettyPrint derivationArg.${name}}";
> +      errors = lib.concatMapStringsSep "\n" makeError overlappingNames;
>      in
>      assert assertMsg envIsExportable
>        "When using structured attributes, `env` must be an attribute set of environment variables.";
>      assert assertMsg (overlappingNames == [ ])
> -      "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${concatStringsSep ", " overlappingNames}";
> +      "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

Seems like a good time to switch this to markdown code quotes.

```suggestion
      "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";
```
