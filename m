From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: don't expose check args when doCheck = false
Date: Sun, 15 Sep 2024 06:16:08 +0000
Message-ID: <327264.rc1759973484@nixpkgs.nixlore.dev>
In-Reply-To: <327264.rc1759757208@nixpkgs.nixlore.dev>
References: <327264@nixpkgs.nixlore.dev> <327264.rc1759757208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327264#discussion_r1759973484
X-GitHub-Login: natsukium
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

I think it is clear that similar actions are needed for other attributes.
