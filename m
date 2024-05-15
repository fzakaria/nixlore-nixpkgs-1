From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octaveFull's XDG desktop shortcut doesnt point to octave-env binary
Date: Wed, 15 May 2024 13:09:06 +0000
Message-ID: <311926.c2112474594@nixpkgs.nixlore.dev>
In-Reply-To: <311926@nixpkgs.nixlore.dev>
References: <311926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311926#issuecomment-2112474594
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! Indeed we never thought about this detail. I pushed a fix in https://github.com/NixOS/nixpkgs/pull/311943 . Here's how I tested it:

```
nix build -L --impure --expr 'with (builtins.getFlake "'$PWD'").legacyPackages.${builtins.currentSystem}; octaveFull.withPackages (ps: with ps; [ signal ])'
readlink result
cat result/share/applications/org.octave.Octave.desktop
```

And note how the paths in the `Exec=` line above is the same as the path to the wrapping derivation (from `readlink result`). I also checked with `gio launch result/share/applications/org.octave.Octave.desktop` that I can `pkg load signal` in the GUI.

Your approval on https://github.com/NixOS/nixpkgs/pull/311943 will be welcomed.
