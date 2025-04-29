From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Tue, 29 Apr 2025 15:35:32 +0000
Message-ID: <401565.c2839369089@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2839369089
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but to see the complete set of features, you need to read cfgtest.c, which shows off everything it can do.

You can see the full available flags and macros in `confuse.h`: https://github.com/libconfuse/libconfuse/blob/040d0ed3ffaffb847adc360c8b17bc255de0371e/src/confuse.h#L71-L102

Points of interest: the program using libconfuse can apply additional flags to `CFG_SEC`, e.g. `CFGF_TITLE` indicates the section expects a title, `CFGF_MULTI` indicates a section can be defined multiple times, `CFGF_NO_TITLE_DUPES` indicates section titles must be unique...

Since libconfuse doesn't have any other attr-like types, I think we can use attrsets to represent sections. However if we are using attrs names for both section names _and_ titles, we need some way to distinguish...

Maybe we can achieve something with `submodule`s and/or `attrTag`s 🤔

For example how should we represent this config in nix:?

```
bookmark gnu
{
    login = "anonymous"
    password = ${ANONPASS:-secret}
    directory = "/pub/gnu"
    host = "ftp.gnu.org"
}

bookmark kernel
{
    host = "ftp.kernel.org"
    directory = "/pub/linux/kernel/v2.6"
    port = 8021
}

groups {
    name = 'Esmé'
    group 1 {
        number = 1
        total = 32
    }

    group empty { }
}
```

One option would be to use a custom delimiter in our attr names that separates section name & title:

(E.g. whitespace delimitation)

```nix
{
  "bookmark gnu" = { /* section */ };
  "bookmark kernel" = { /* section */ };
  groups = {
    # groups section
    "group 1" = { /* section */ };
    "group empty" = { /* section */ };
  };
}
```

Another option would be to flip back and forth between section name and title when walking down the attr path:


```nix
{
  bookmark.gnu = { /* section */ };
  bookmark.kernel = { /* section */ };
  groups."" = {
    # groups section
    group."1" = { /* section */ };
    group.empty = { /* section */ };
  };
}
```

As you can see, untitled sections get awkward in that example. Here I used an empty string attr name to represent an untitled `groups` section.

We could consider using a list to represent repeated untitled sections definitions, since actual libconfuse lists always have primitive element types.

```nix
{
  groups = [
    {
      # groups section
      group."1" = { /* section */ };
      group.empty = { /* section */ };
    }
  ];
}
```

This could get confusing to users; “why is a section sometimes attrs-of-attrs and other times list-of-attrs?”

We could also introduce helper functions that produce a `_type`-tagged attrs representing a specific kind of section. This could be represented in the module system as an `attrTag` and/or `submodule` type.

```nix
lib.mkMerge [
  (lib.mkSection "bookmark" "gnu" { })
  (lib.mkSection "bookmark" "kernel" { })

  (lib.mkSection "groups" null (lib mkMerge [
    (lib.mkSection "group" "1" { })
    (lib.mkSection "group" "empty" { })
  ]))
]
```

The disadvantage is that users need to import `lib` to access the functions. Also, the produced value is somewhat opaque; especially if values are automatically coerced during option-definition merging. The above example feels more like lisp than nix...
