From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 23 Mar 2025 13:13:23 +0000
Message-ID: <386513.rc2009113303@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1997557110@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1997557110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r2009113303
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -455,7 +455,7 @@ let
>          lib.mapAttrs
>            (
>              name: value:
> -            lib.throwIf (finalAttrs.doInstallCheck && attrs.${name} == [ ])

Ok, I see how not having the doInstallCheck is better for overriding. Thus:
- let's fix the commits, so that we don' introduce it temporarily and remove it later
- let's fix the error message, which still refers to installCheck (?)
