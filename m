From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rethink-sans: init at 0-unstable-2023-10-11
Date: Thu, 24 Oct 2024 13:28:10 +0000
Message-ID: <303589.r2392524257@nixpkgs.nixlore.dev>
In-Reply-To: <303589@nixpkgs.nixlore.dev>
References: <303589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303589#pullrequestreview-2392524257
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this should have `dontConfigure` and `dontBuild`:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4qkg050y0cz9visr9hhrjhign00ks87y-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash
/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash: line 1: python3: command not found
ls: cannot access 'documentation/*.py': No such file or directory
/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash: line 1: python3: command not found
###
# Build targets for 
###

  make build:  Builds the fonts and places them in the fonts/ directory
  make test:   Tests the fonts with fontbakery
  make proof:  Creates HTML proof documents in the proof/ directory
  make images: Creates PNG specimen images in the documentation/ directory

Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/3sagz7b7fggjhflp7jb4am41vs1fawn9-rethink-sans-0-unstable-2023-10-11
checking for references to /build/ in /nix/store/3sagz7b7fggjhflp7jb4am41vs1fawn9-rethink-sans-0-unstable-2023-10-11...
patching script interpreter paths in /nix/store/3sagz7b7fggjhflp7jb4am41vs1fawn9-rethink-sans-0-unstable-2023-10-11
```
