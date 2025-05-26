From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 11:23:37 +0000
Message-ID: <401565.c2909386653@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2909386653
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC, there's just this fundamentally confusing thing about libconfuse:
> 
> 1. Repeated titled sections get merged by `(name, title)`.
> 2. Repeated untitled sections do not get merged.
> 
> We don't need the ability to represent 1) in nix: we have our own robust merge tooling (the module system). We do need to be able to represent 2), however.

This is how it works for the dovecot config as well. What I had in mind for this was pretty simple, this is one of the use cases for being able to overwrite section type and name as opposed to being locked to the attr name. Additionally, sections are allowed to be defined in a list. If you don't care about being able to merge previously defined attrs, you can just put it all in a list:

```
{
  type = [
    {foo = 1;}
    {bar = 2; baz = 3;}
  ];
}
```

becomes

```
type {
  foo = 1
}
type {
  bar = 2
  baz = 3
}
```

If you do care about being able to merge one of them, you can give them a more meaningful name:

```
mkMerge [
  {
    type = [{foo = 1;}];
    special = {
      section.type = "type";
      bar = 2;
    };
  }
  {
    special.baz = 3;
  }
]
```

becomes

```
type {
  bar = 2
  baz = 3
}
type {
  foo = 1
}
```

The same behavior technically applies to named sections, but there's no point in defining them multiple times in the first place. (If we want to, we could make it throw an error when they occur multiple times. Personally I wouldn't bother, because it makes your life harder in every way so just don't do it. It's not wrong to allow it because they get merged anyway.)

> For example, libconfuse preserves the order of sections. I'm wary about not being able to represent that in nix (IIUC, if you want some config value that's an ordered list of structs, that's the only to do it with libconfuse).

Giving them an explicit order could also be handled via the override:

```
{
  # order of definition
  foo = [...];
  # lexically ordered. define a function that adds section.name = null if you want
  "foo a" = {section.name = null; x = 1;};
  "foo ab" = {section.name = null; x = 1;};
  "foo b" = {section.name = null; x = 1;};
  "foo z" = {section.name = null; x = 1;};
}
```

I think this is a good balance between the model being 100% accurate (which would probably be a list of definitions instead of a set, and the list elements being sets with the name inside), and keeping both the implementation and the interface simple (I would really rather not have something that crawls through a list looking for an element with a certain name instead of just accessing the already indexed element of an attrset with that name).
