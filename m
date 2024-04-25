From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Thu, 25 Apr 2024 05:06:35 +0000
Message-ID: <271307.c2076364419@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2076364419
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To reiterate, my use case is "select any `*.rs` file iff it is inside a folder named `bin`".

Ah sorry, I didn't fully think through your use case! It turns out it's trickier than I anticipated, but I believe it would still be doable with the proposed interface:

```nix
rec {
  # All files under a path that are not within a directory of a specific name
  # Doesn't have to recurse into the directories not included
  withoutDirectories = dirs:
    directoryFilter {
      recurseInto = { components, ... }: ! elem (last components) dirs;
      includeFile = { ... }: true;
    };

  # By inverting using `difference`, we get all files _within_ specific directories!
  # Unfortunately this implementation does need to recurse into all such directories
  withinDirectories = dirs: path:
    difference path (withoutDirectories dirs path);
  
  # All Rust files under any `bin`
  rustUnderBin = intersection
    (withinDirectories [ "bin" ] ./.)
    (fileFilter (file: file.hasExt "rs") ./.)
}
```

However, we can actually have a more efficient implementation of `withinDirectories`, because file sets can represent entire directories being included without recursing into them. That would suffice for your use case, and would additionally also allow filtering use cases:
```nix
# Filter out all `.git` directories, without recursing into any of them!
difference ./. (withinDirectories [ ".git" ] ./.)
```

So instead of `directoryFilter`, what do you think of just having a `withinDirectories` for now? Along with its dual `withoutDirectories`, we'd have all currently-known use cases covered.
