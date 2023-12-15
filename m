From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators: made toLua accept derivations too
Date: Fri, 15 Dec 2023 11:00:26 +0000
Message-ID: <274308.rc1427845131@nixpkgs.nixlore.dev>
In-Reply-To: <274308.patch.794808ac5421@nixpkgs.nixlore.dev>
References: <274308@nixpkgs.nixlore.dev> <274308.patch.794808ac5421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274308#discussion_r1427845131
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -525,6 +525,8 @@ ${expr "" v}
>            "(${v.expr})"
>          else if v == { } then
>            "{}"
> +        else if libAttr.isDerivation v then
> +          ''"${toString v}"''

(not very important and can be ignored)

We can delegate it to `builtins.toJSON v`  like `isInt v` and `isString v` to ensure proper quoting and escaping. Though, for store paths it shouldn't require escapes.

P.S. I would assume that `''"${v}"''` would work the same as `''"${toString v}"''` .
