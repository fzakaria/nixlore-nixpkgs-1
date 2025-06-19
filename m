From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 21:06:43 +0000
Message-ID: <391544.rc2157661012@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2157532315@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2157532315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157661012
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -104,7 +104,7 @@ let
>      let
>        invalidDefs = filter (def: !check def.value) defs;
>      in
> -    if invalidDefs != [ ] then "Definition values: ${showDefs invalidDefs}" else null;
> +    if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;

This particular line is part of the new `v2.merge` interface, and a `message` attribute is preferable over a plain error string for forward compatibility. (and it's a cold path)
Initially we didn't have the `message` attribute, so probably one of the types still sets it to a string. `either` seems to be the only one.
