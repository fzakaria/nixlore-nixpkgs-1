From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Wed, 06 Mar 2024 11:04:45 +0000
Message-ID: <292310.rc1514272225@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510181607@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510181607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1514272225
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    `pred`
> +
> +    : Predicate that needs to succeed, otherwise `msg` is thrown
> +
> +    `msg`
> +
> +    : Message to throw in case `pred` fails

I think ideally `argument` documentation must happen by the user inside the doc-comment. 
As of RFC145 it is okay to document structured attributes outside of the doc-comment, such as:

```nix
/** Doc comment*/
{
  /** Doc for attribute 'foo' */
  foo
}:
 foo
```

We should come up with a nice convention, i think it could also make sense to have everything at one place; in the doc-comment. 

Less magic, keep it simple.

```nix
/** 
Doc comment

# Inputs

...some nice convention to document foo?

*/
{
  foo
}:
 foo
```


Yes this has pros / cons, but one of the big pro is that it reduces technical complexity by a lot.
