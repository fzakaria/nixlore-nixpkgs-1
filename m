From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.unique: Check inner type deeply
Date: Thu, 01 Feb 2024 22:41:27 +0000
Message-ID: <284512.rc1475255437@nixpkgs.nixlore.dev>
In-Reply-To: <284512.patch.bd285d2c11a4@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev> <284512.patch.bd285d2c11a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512#discussion_r1475255437
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -629,7 +629,7 @@ rec {
>      unique = { message }: type: mkOptionType rec {
>        name = "unique";
>        inherit (type) description descriptionClass check;
> -      merge = mergeUniqueOption { inherit message; };
> +      merge = mergeUniqueOption { inherit message; inherit (type) merge; };

This feels like a small layer violation to me, `lib/options.nix` should only _provide` merge functions, not make use of them.

Instead we could do this:
```suggestion
      merge =
        if length defs == 1 then
          # Makes sure that nested values are also type-checked
          type.merge loc defs
        else
          throw "The option `${showOption loc}' is defined multiple times while it's expected to be unique.\n${message}\nDefinition values:${showDefs defs}\n${prioritySuggestion}";
```
