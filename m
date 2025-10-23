From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Thu, 23 Oct 2025 06:58:05 +0000
Message-ID: <271762.rc2454111308@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453541274@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453541274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2454111308
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -45,21 +45,44 @@ let
> [...]
>      };
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if args ? stdenv then
> +        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''

Addressed as

> On Nixpkgs >= 26.05 (or precisely, oldest supported release >= 25.11),
