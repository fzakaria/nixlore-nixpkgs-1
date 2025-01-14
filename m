From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 12:28:48 +0000
Message-ID: <370232.rc1914736586@nixpkgs.nixlore.dev>
In-Reply-To: <370232.rc1914731095@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.rc1914731095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1914736586
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,15 +14,50 @@ let
> [...]
> +                    # we got just an attr set instead of function
> +                    overlay
> +                  else if lib.isFunction first then
> +                    first final
> +                  else
> +                    first;
> +              in
> +              f (lib.extends twoArgsOverlay origArgs);



Indeed, I never can find whatever I need in the stdlib. Thanks!
