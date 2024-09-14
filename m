From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: don't expose check args when doCheck = false
Date: Sat, 14 Sep 2024 15:50:52 +0000
Message-ID: <327264.rc1759757208@nixpkgs.nixlore.dev>
In-Reply-To: <327264.patch.2e2f18813c24@nixpkgs.nixlore.dev>
References: <327264@nixpkgs.nixlore.dev> <327264.patch.2e2f18813c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327264#discussion_r1759757208
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -342,9 +342,19 @@ let
> [...]
> +    } // optionalAttrs (attrs ? disabledTests) {
> +      # `escapeShellArgs` should be used as well as `disabledTestPaths`,
> +      # but some packages rely on existing raw strings.
> +      disabledTests = attrs.disabledTests;
> +    } // optionalAttrs (attrs ? pytestFlagsArray) {
> +      pytestFlagsArray = attrs.pytestFlagsArray;
> +    } // optionalAttrs (attrs ? unittestFlagsArray) {
> +      unittestFlagsArray = attrs.unittestFlagsArray;

The flags arrays should also in the future switch over to `escapeShellArgs` (or structured attrs), maybe a comment for those as well would be nice. I myself have done workarounds like `[ "-m" "'not flaky'" ]`. Not a blocker
