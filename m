From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Tue, 05 Dec 2023 03:27:18 +0000
Message-ID: <271307.c1839940023@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1839940023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like to bunch up many operations into a single call, because composition tends to be more flexible and self-explanatory. Nonetheless, maybe we have a case here where combined functionality is not to the detriment of flexibility, and does not result in ambiguity? (Note: check again) What about
> 
> ```nix
> fileset.filterNodes {
>   directory = { name, hasExt, ... }: ... /*bool*/;
>   file = { name, hasExt, ... }: ... /*bool*/;
> }
> ```
> 
> Still not getting good vibes tbh.

I've also thought about this. Here's how I think it could look:

```nix
fileset.directoryFilter {
  # Whether to recurse into a directory
  recurseInto = { name, components, subpath, ... }: ... /*bool*/;
  # Whether to include a file
  includeFile = { name, dirComponents, dirSubpath, components, subpath, hasExt, type, ... }: ... /*bool*/;
} ./.
```

Then we could have
```nix
withoutDirectories = dirs: directoryFilter {
  directory = path;
  recurseInto = { name, ... }: ! elem name dirs;
  includeFile = _: true;
})

withoutDirectories [ "target" ] ./.
```

Furthermore we can easily implement `fileFilter` using `directoryFilter`:
```nix
fileFilter = pred: directoryFilter {
  recurseInto = { ... }: true;
  includeFile = pred;
}
```

_And_ this "fixes" https://github.com/NixOS/nixpkgs/issues/269517 because it can be used to implement a replacement for `lib.cleanSource`.

It's actually not even that bad, because three major problems with `builtins.path` are addressed with this function:
- We don't pass absolute paths in strings to the function, so there's no way for the filter functions to be impure.
- Because file sets can't represent empty directories, users don't need to worry about recursing into directories, because empty ones are filtered out anyways in the end.
- The logic regarding recursion into directories and filtering of files is completely separate and obvious.

I'm liking this!
