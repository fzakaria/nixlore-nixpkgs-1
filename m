From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Sun, 07 Jan 2024 11:50:50 +0000
Message-ID: <277316.c1880036021@nixpkgs.nixlore.dev>
In-Reply-To: <277316@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#issuecomment-1880036021
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 1fdcdc2f1be30b500145ea74a7aec7df36062390 `alacritty-theme: unstable-2023-11-07 → unstable-2023-12-28` broke the `atacritty-theme` build on `x86_64-linux` as:

```
$ nix build --no-link -f. alacritty-theme -L
alacritty-theme> Running phase: unpackPhase
alacritty-theme> unpacking source archive /nix/store/fspc2v4jrpfx30avp5aagfigq0vhy8pz-source
alacritty-theme> source root is source/themes
alacritty-theme> Running phase: patchPhase
alacritty-theme> Running phase: updateAutotoolsGnuConfigScriptsPhase
alacritty-theme> Running phase: installPhase
alacritty-theme> install: missing file operand
alacritty-theme> Try 'install --help' for more information.
```

*UPDATE*: Possibly because themes were converted to `*.toml` upstream: https://github.com/alacritty/alacritty-theme/commit/11664caf4c2bfae94e006e860042f93b217fc0f7
