From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Thu, 29 May 2025 07:43:26 +0000
Message-ID: <411409.c2918594439@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2918594439
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see some problems with this, because notably at least the `difference` combinator requires the ability to list directory entries. E.g. this won't work:
> 
> ```
> difference (virtual ./.) (virtual ./foo.nix)
> ```
> 
> I'm worried that other parts of the library also won't work as people would expect.

~~Actually, this example works fine. Because `virtual ./.` represents an empty directory, given that there are no files listed explicitly. Thus, the result is an empty directory as well: `virtual ./.`.~~ Edit: See next comment.


> Instead, if you want to use file sets for selecting files, how about an implementation like this:
> 
> [...]
>
> * Intersecting that with the paths that have changed.

The problem is that a basic intersection (exact match) with existing files will not catch additions. So you'd need to be smarter than that. But prefix based matching will also not work, that's why the code owners file supports globs. Now we need to re-implement globs in Nix... gnah.

> Although I'm also having a hard time imagining how a fileset-based code owner specification that doesn't suffer from other problems would look like.

Here's an example of what I currently have:

```nix
{
  ci = {
    match = [
      ../.github/actions
      ../.github/workflows
      ../ci
      ../shell.nix
    ];
    maintainers = with maintainers; [
      azuwis
      infinisil
      mic92
      philiptaron
      wolfgangwalther
      zowoq
    ];
    teams = with teams; [
      security
    ];
  };

  templates = {
    match = [
      [
        ../.github
        ({ name, ... }: lib.hasInfix "_TEMPLATE" name)
      ]
    ];
    maintainers = with maintainers; [
      infinisil
      sigmasquadron
    ];
  };

  owners = {
    match = [
      ../maintainers/owner-list.nix
    ];
    maintainers = with maintainers; [
      infinisil
      philiptaron
    ];
  };

  editorconfig = {
    match = [
      ({ hasExt, ... }: hasExt "editorconfig")
    ];
    maintainers = with maintainers; [
      mic92
      zowoq
    ];
  };
}
```

which replaces this part:

```
# CI
/.github/*_TEMPLATE*                    @SigmaSquadron
/.github/actions                        @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther
/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther
/.github/workflows/check-format.yml     @infinisil @wolfgangwalther
/.github/workflows/codeowners-v2.yml    @infinisil @wolfgangwalther
/.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron @wolfgangwalther
/ci                                     @infinisil @philiptaron @NixOS/Security @wolfgangwalther
/ci/OWNERS                              @infinisil @philiptaron

# Development support
/.editorconfig @Mic92 @zowoq
/shell.nix @infinisil @NixOS/Security
```

The translation isn't 100% exact, because I did a few things that I consider improvements:
- I removed the special handling for check-format/codeowners/nixpkgs-vet, because I really doubt that the intention here was to stop all others listed in the workflows line from being owners for those files.
- Added shell.nix to the ci group, because those are closely related (for example the pinned nixpkgs instance etc.)
- Made the editorconfig part match all `.editorconfig` files in the repo (because we recently split things up for more locality)

Yes - it's **very** verbose (at least in terms of LOC) compared to the owners file. But it has more flexibility, built-in consistency control and I think it's actually not harder to understand at all.

Without showing the implementation and purely based on your imagination what the code is supposed to mean - which problems do you see with this Nix implementation?
