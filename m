From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: remove deprecated functions and attributes
Date: Thu, 27 Jun 2024 08:42:26 +0000
Message-ID: <322755.rc1656717600@nixpkgs.nixlore.dev>
In-Reply-To: <322755.rc1655658158@nixpkgs.nixlore.dev>
References: <322755@nixpkgs.nixlore.dev> <322755.rc1655658158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322755#discussion_r1656717600
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1372,30 +1350,14 @@ let
> [...]
> -    (k: lib.warn "External use of `lib.modules.${k}` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.")
> -    {
> -      inherit
> -        applyModuleArgsIfFunction
> -        dischargeProperties
> -        mergeModules
> -        mergeModules'
> -        pushDownProperties

We haven't managed to come up with an alternate solution for `pushDownProperties`, so to be fair we should un-deprecate this one.
We didn't get issues about any of the others in this list, so those could be removed.
