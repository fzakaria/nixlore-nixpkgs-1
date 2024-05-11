From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Sat, 11 May 2024 04:19:18 +0000
Message-ID: <310552.c2105535534@nixpkgs.nixlore.dev>
In-Reply-To: <310552@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#issuecomment-2105535534
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to come up with, that maybe we should pass these environment to fish by `passthru` , and edit `fish.nix` to add all plugin's dependency to fish's `PATH`.

To do something like rime and vscode, pass plugins as arguments of fish, instead of just adding into `systemPackages` , and processing `XDG_DATA_DIRS` and `PATH` in fish itself.

like
In user's configuration
```
fish-with-pluguins.override {
    fishPlugins = with fishPlugins [
      fzf
    ];
}
``` 

In fishPlusgins.fzf's nix:
```
passthru.dependency = [
    coreutils
    file
    findutils
];
```

In fish's nix, add all its plugins' dependency to itself's PATH.

CC fish maintainer @adamcstephens @cole-h @winterqt sorry for bother
