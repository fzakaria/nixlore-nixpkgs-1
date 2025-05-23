From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:49:34 +0000
Message-ID: <410113.rc2104638455@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104638455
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

That example is actually valuable to illustrate what is meant by "more attributes than desirable". Instead of a warning, how about putting that text into an example box? Although it's not entirely wrong to make it a warning because it's a potential pitfall and source of inscrutable errors. May be enough to move it to the documentation of `lazy`.
