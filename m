From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrTag: init
Date: Mon, 15 Apr 2024 18:15:22 +0000
Message-ID: <304328.rc1566252574@nixpkgs.nixlore.dev>
In-Reply-To: <304328.patch.c130626a32e1@nixpkgs.nixlore.dev>
References: <304328@nixpkgs.nixlore.dev> <304328.patch.c130626a32e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304328#discussion_r1566252574
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1726,6 +1728,75 @@ rec {
> [...]
> +    }
> +    => "It's the string Paul"
> +
> +    matchAttrTag "test" { unknown = null; } {
> +      n = number: "It's the number ${toString number}";
> +      s = str: "It's the string ${str}";
> +    }
> +    => error: test: No handler for tag "unknown"

`"test"` doesn't seem like a great example. It'd help to have a more realistic use case. When it's a realistic example, it's easier to see what's expected from the context.

When this error occurs in the context of a module that defines an option of type `attrTag ...`, this case will only occur due to programming error, and I don't think the module author should have the foresight to clarify that in the context.

In other cases, you probably do want the context to be quite general.
Maybe we should have another function that takes an option instead of its value? Doesn't work for attrTags when used as part of type constructors like `attrsOf` though.
