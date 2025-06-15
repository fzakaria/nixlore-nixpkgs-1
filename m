From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: require to specify the purpose of the patch
Date: Sun, 15 Jun 2025 03:09:11 +0000
Message-ID: <416157.rc2147409574@nixpkgs.nixlore.dev>
In-Reply-To: <416157.rc2147013100@nixpkgs.nixlore.dev>
References: <416157@nixpkgs.nixlore.dev> <416157.rc2147013100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416157#discussion_r2147409574
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -521,6 +521,9 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
>  >
>  > See [Versioning](#versioning) for details on package versioning.
>  
> +No matter which method you take to include the patch, you _must_ state the purpose of the patch clearly, either by adding a comment above it, or by setting the filename of the patch.
> +A good explanation _should_ state what the fix addresses and, if not self-explanatory, how it resolves the issue. For example, "fix gcc14 build by adding missing includes".

I don't have strong opinions, but I'll try to detail my thoughts.


If asked, I would phrase the above suggestions something like this:


```suggestion
Regardless of how the patch is included, you MUST ensure its purpose is clear and obvious. This enables other maintainers to more easily determine when old patches are no longer required. Typically, you can improve clarity with carefully considered filenames, attribute names, and/or comments; these should explain the patch's _intention_. Additionally, it may sometimes be helpful to clarify _how_ it resolves the issue. For example: _"fix gcc14 build by adding missing include"_.
```

That said, while I am a native English speaker, we're definitely getting into the realm of subjective nit-picking here :slightly_smiling_face: 

"the patch's intention" and "what the patch fixes" are fairly interchangeable. The former is slightly more precise; maybe a patch isn't _fixing_ something per-se but making some other improvement? Unlikely, but possible. The latter is slightly simpler, maybe it gets the point across better?

---

Also:

"Regardless on how the patch is included" and "No matter which method you take to include the patch" both read as if they are continuing on from a paragraph discussing various methods for including a patch in a derivation, but I don't see that context in the README.

Immediately before is an admonishment about versioning, then before that (the only other paragraph in this section) reads:

> Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.
> When using the `patches` parameter to `mkDerivation`, make sure the patch name clearly describes the reason for the patch, or add a comment.

This raises two questions:
1. should we group both paragraphs together, before the admonition?
2. is the opening phrase slightly off, or is some other text missing?
