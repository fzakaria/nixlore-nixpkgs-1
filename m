From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 17:27:17 +0000
Message-ID: <410113.rc2105100666@nixpkgs.nixlore.dev>
In-Reply-To: <410113.rc2104638455@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev> <410113.rc2104638455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2105100666
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> -    version of `types.attrsOf
> -          `, allowing attributes to depend on each other.
> +:   _Shorthand for `types.attrsWith { lazy = true; elemType = t; }`._
>  
> -    ::: {.warning}
> -    This version does not fully support conditional definitions! With an
> -    option `foo` of this type and a definition
> -    `foo.attr = lib.mkIf false 10`, evaluating `foo ? attr` will return

It's an *illustration*, and I'd appreciate if we treated it like an example, which is always very good to have. I don't mind where it lives, and it's fine to move it over if you want to ease the flow on these commonly used items here. Also the piece on `emptyValue` would be gone entirely. Admittedly it's a niche use case, but this reference documentation, the level of detail is not bounded from above here.
