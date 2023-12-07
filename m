From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Thu, 07 Dec 2023 00:19:27 +0000
Message-ID: <271597.rc1418151023@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415459534@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415459534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1418151023
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -192,10 +195,25 @@ let
> [...]
> +      in attrs.passthru.updateScript or [ update-python-libraries filename ];
> +    }
> +    // lib.optionalAttrs (dependencies != []) {
> +      inherit dependencies;
> +    }
> +    // lib.optionalAttrs (optional-dependencies != {}) {
> +      inherit optional-dependencies;
> +    };

I was torn about that myself, but settled on optional attrs because it's less of a change from what we have right now with `passthru.optional-dependencies`.
I would actually also prefer to just be able to rely on these attributes existing.
