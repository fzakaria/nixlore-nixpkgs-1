From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 15:26:25 +0000
Message-ID: <411760.rc2112190230@nixpkgs.nixlore.dev>
In-Reply-To: <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev> <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#discussion_r2112190230
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -63,7 +64,7 @@ let
>    */
>    mkDerivation =
>      fnOrAttrs:
> -    if builtins.isFunction fnOrAttrs then

Feedback for the Nix team: I'd support having `builtins.isFunction` return `true` for callable attrsets, aka those with `__functor`. It's a bug factory having `builtins.isFunction` return `false` but `lib.isFunction` return `true`.

Is there a Nix issue for this? Has this ever been considered? There are obviously backwards compatibility issues, but that's just a path straight to ossification.

As a reviewer, it's hard to determine whether code that used `builtins.isFunction` rather than `lib.isFunction` was an intentional choice or an unintentional one.
