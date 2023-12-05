From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Tue, 05 Dec 2023 11:47:06 +0000
Message-ID: <271597.rc1415459534@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1415459534
X-GitHub-Login: SuperSandro2000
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

I am wondering if it would be nice to just expose those as empty lists to make wrappers around those easier?
