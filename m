From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 13:54:37 +0000
Message-ID: <271762.rc2452191073@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2452137214@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2452137214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2452191073
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -43,21 +43,41 @@ let
> [...]
>      };
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if !(lib.isFunction args) && (args ? stdenv) then
> +        f.override { stdenv = args.stdenv; } args

I guess such a warning/throw would have to be conditional on `lib.oldestSupportedReleaseIsAtLeast 2511`, because these kinda _"do abc instead of xyz"_ warnings must only be shown once we are confident all supported versions of nixpkgs actually support _"abc"_.
