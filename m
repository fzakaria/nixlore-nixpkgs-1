From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 14 Aug 2025 15:47:50 +0000
Message-ID: <391544.rc2277016174@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133792163@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133792163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2277016174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
> [...]
> +              defs = defsFinal;
> +            }
> +          else
> +            {
> +              headError = null;
> +              value = mergedValue;
> +              valueMeta = { };
> +            }

> Would you be okay with delaying this into a follow-up PR?

I'd prefer not to because soon after the merge, adding `type` will have to be considered a breaking change.

@infinisil I see the problem now. My suggestion isn't just the effective type _of an option_, because yes, we have a perfectly fine `options` for that.
Where it matters is when the types are nested and dependent, for example as in [this commit](https://github.com/NixOS/nixpkgs/pull/429189/commits/4cd56ede33a6980cd81b31bd8ff51f7776871cee).
In such a case, `valueMeta.attrs.<name>.type` can only be provided by `attrsWith`, where it would interfere with the `valueMeta.attrs.<name>`, which is an open attrset where a user-provided `type` may exist.
The straightforward solution to this is to change the `valueMeta` of `attrsWith` to have
`valueMeta.attrs.<name>.{valueMeta, type}` instead of `valueMeta.attrs.<name> = valueMeta // { type }`, or `valueMeta.types.<name>` in addition to `valueMeta.attrMetas.<name>`, or something like that.
But is that really nicer than always having `type` in `valueMeta`?
User code that traverses more than a single submodule will have to deal in values of `{ type; value; valueMeta; }` instead of `{ value; valueMeta; }`.

I think I've made my case. I'll let you decide and support that.
