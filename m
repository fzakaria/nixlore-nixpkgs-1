From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Sat, 24 May 2025 15:40:05 +0000
Message-ID: <400408.rc2105865142@nixpkgs.nixlore.dev>
In-Reply-To: <400408.patch.c4bc9401957e@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev> <400408.patch.c4bc9401957e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#discussion_r2105865142
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
> @@ -421,6 +552,99 @@ nameDrvAfterAttrName (
> [...]
> +          env = {
> +            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
> +          };
> +        }
> +      )
> +    );
> +
>      pieExplicitDisabled = brokenIf (stdenv.hostPlatform.isMusl && stdenv.cc.isClang) (

`allExplicitDisabledPie` and this one, `pieExplicitDisabled`, are the only tests in this file that fails for me on `x86_64-linux` now.
