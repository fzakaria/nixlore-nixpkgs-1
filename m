From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Wed, 17 Apr 2024 11:38:29 +0000
Message-ID: <303811.rc1568701970@nixpkgs.nixlore.dev>
In-Reply-To: <303811.rc1564335835@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev> <303811.rc1564335835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#discussion_r1568701970
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -286,83 +329,98 @@ in {
> [...]
> -        fileset = ./.;
> -      }
> -      => <error>
> +    # Inputs
> +
> +    Takes an attribute set with the following attributes
> +
> +    ## root (required, Path)

In this particular case, you won't need a nested definition list though, right? You could convert the heading style into a single definition list:

```
`root` (Path; _required_)
: definition of root

`fileset` (FileSet; _required_)
: definition of fileset
```

As for the indentation, I always follow the same [indentation rule](https://spec.commonmark.org/0.31.2/#list-items) as normal markdown lists and nested lists: make sure the content of the definition starts at the same level of indentation:

```
`attributeSet`
: Definition of attribute set.
  Note that it starts in column 2 of the text (counting from 0), so any lines that follow it and should be part of the definition must also have at least 2 spaces at the beginning.

  Line breaks are ok, as long as the content still has the 2 spaces at the beginning.

  `attribute1`
  : This is a definition for an attribute of `attributeSet`.
    Note that it starts in column 4 now, so any lines that should be part of `attribute` must also have at least 4 spaces at the beginning.

    As always, line breaks are still ok, as long as the content has 4 spaces at the beginning.

  `attribute2`
  : Since `attribute2` started with only 2 spaces of indentation, it's part of the content of `attributeSet` instead of the content for `attribute1`.
```

![20240417T043740](https://github.com/NixOS/nixpkgs/assets/160084/b6aab902-963e-45fd-b761-b76d311bdf04)

You can't go wrong by ensuring content always starts on the same column.
