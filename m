From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Sat, 17 Feb 2024 12:50:05 +0000
Message-ID: <271597.rc1493331841@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1493331841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -193,10 +199,27 @@ let
> [...]
> +    // lib.optionalAttrs (dependencies != []) {
> +      inherit dependencies;
> +    }
> +    // lib.optionalAttrs (optional-dependencies != {}) {
> +      inherit optional-dependencies;
> +    } // lib.optionalAttrs (build-system != []) {
> +      inherit build-system;
> +    };

```suggestion
    }
    // lib.optionalAttrs (build-system != []) {
      inherit build-system;
    };
```

Keep the same style as before.
