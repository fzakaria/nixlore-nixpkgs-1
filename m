From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Thu, 13 Mar 2025 12:30:22 +0000
Message-ID: <389336.c2721094283@nixpkgs.nixlore.dev>
In-Reply-To: <389336@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336#issuecomment-2721094283
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll take a look at this, but I suspect there are quite a few update scripts with this problem.

As an example, the update scripts I'm running use a nix shell with stdenv to do things, and stdenv writes a lot of stuff to stdout:

```
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/n7yzggkqjdj6bmdc1hj9zfiwgsq4y9rd-source-patched
source root is source-patched
Running phase: patchPhase
Running phase: configureNuget
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
[...]
```

Another example, `nix-update lumafly` prints most of its output to stdout:

```
$ nix eval --json --impure --expr '
[...]
}' --extra-experimental-features 'flakes nix-command'
fetch https://github.com/TheMulhima/lumafly/releases.atom
Update 3.1.0.0 -> 3.3.0.0 in /home/david/src/nixpkgs/pkgs/by-name/lu/lumafly/package.nix
$ nix-build --expr 'let src = (import "/home/david/src/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/home/david/src/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."lumafly".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; })' --extra-experimental-features 'flakes nix-command'
$ nix-build /home/david/src/nixpkgs -A lumafly.fetch-deps --no-out-link
$ /nix/store/1k7qqc7q8ksz0i7la6w1z9k0zi2240w7-lumafly-3.3.0.0-fetch-deps
Package maintainers:
  - Rohan Rao (@rohanssrao)
$ git -C /home/david/src/nixpkgs diff -- /home/david/src/nixpkgs/pkgs/by-name/lu/lumafly/package.nix
No changes detected, skipping remaining steps
```

So all packages that use `passthru.updateScript = nix-update-script { };` will presumably be similar.
