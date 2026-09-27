From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pd-plugins/Gem no longer works
Date: Sun, 27 Sep 2026 10:37:42 +0000
Message-ID: <261228.c5855096035@nixpkgs.nixlore.dev>
In-Reply-To: <261228@nixpkgs.nixlore.dev>
References: <261228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261228#issuecomment-5855096035
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible today. I hit this switching my personal Pure Data setup from nixpkgs-unstable's `puredata-with-plugins` to packages built in my own NUR repo ([kugland/nur-packages](https://github.com/kugland/nur-packages)), which vendors and updates the same `puredata`/`pd-else` derivations nixpkgs uses, wrapped with an unmodified copy of `pkgs/by-name/pu/puredata/wrapper.nix`.

- `puredata` there is 0.56-5 (nixpkgs-unstable is still on 0.55-2 as of this writing).
- `gem` is untouched, still `gem-unstable-2023-07-28` from nixpkgs, just rebuilt against the newer `puredata` via `.override { inherit puredata; }`.

Same symptom, same root cause you found: `gem`'s `package.nix` has no `postInstall`, so its build system's `make install` puts its Pd classes at `$out/lib/pd/extra/Gem/`, three levels below where `wrapper.nix`'s flat `-path ${x}/` can reach. `pd -nogui -batch` on a patch containing `gemhead` fails with:

```
gemhead
error: ... couldn't create
```

For comparison, in the same wrapped `pd`, `cyclone`, `maxlib`, `helmholtz~`, `pd-else`, `puremapping`, and `zexy` objects all instantiate fine (plus a deliberately bogus object name correctly fails to create, confirming the check isn't vacuous) — so this is specific to `gem`'s install layout, not a general path-search issue.

Given your finding that moving `Gem/` up to `$out/` gets it loading but then segfaulting, the path mismatch may be masking a second, deeper problem in `gem` itself.
