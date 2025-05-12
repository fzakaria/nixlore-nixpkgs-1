From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Mon, 12 May 2025 08:19:20 +0000
Message-ID: <391544.rc2084098532@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2084098532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -204,6 +205,10 @@ let
>          # definition values and locations (e.g. [ { file = "/foo.nix";
>          # value = 1; } { file = "/bar.nix"; value = 2 } ]).
>          merge ? mergeDefaultOption,

In order to properly detect "misuse" of `// { check }` onto a `checkAndMerge`-based type, we may have to make `check` and `merge` optional too.

Removing `check` from type constructors like `attrsOf` and `submodule` is probably a good thing, because when users rely on the `check` function of these types, they tend to be unaware that it only checks the head, i.e. `isAttrs`, as the rest is (necessarily) checked in `merge`, not `check`.

`addCheck` should then also propagate the missing-ness of `check`.
