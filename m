From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: fix disabledForGRafter deprecation message
Date: Tue, 30 Jan 2024 06:15:11 +0000
Message-ID: <284908.rc1470641054@nixpkgs.nixlore.dev>
In-Reply-To: <284908.patch.299c7fee7631@nixpkgs.nixlore.dev>
References: <284908@nixpkgs.nixlore.dev> <284908.patch.299c7fee7631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284908#discussion_r1470641054
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
> @@ -15,7 +15,7 @@ else
>  if builtins.hasAttr "disabledForGRafter" args then
>  throw ''
>    `disabledForGRafter` is superseded by `disabled`.
> -  Use `disabled = gnuradioAtLeast "${unwrapped.versionAttr.major}";` instead.
> +  Use `disabled = gnuradioAtLeast "${args.disabledForGRafter}";` instead.

Hmm :) Indeed a hard to spot mistake!
