From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Wed, 26 Mar 2025 16:13:07 +0000
Message-ID: <393332.c2754978513@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2754978513
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't reproduce this with `nix run nixpkgs/nixos-unstable#godot-mono`.  Maybe that's not the right branch?

Do you have `DOTNET_ROOT` set, or have `dotnet` in your PATH?

The wrapper should be superseding both of those things:

```
#! /nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e
export DOTNET_ROOT='/nix/store/kxpqml1khqyhv75bc5ldb7rcyh89xm2w-dotnet-sdk-wrapped-8.0.114'
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/kxpqml1khqyhv75bc5ldb7rcyh89xm2w-dotnet-sdk-wrapped-8.0.114/bin'':'/':'}
PATH='/nix/store/kxpqml1khqyhv75bc5ldb7rcyh89xm2w-dotnet-sdk-wrapped-8.0.114/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
exec -a "$0" "/nix/store/b4qw22gdanmx24x95a3jfhfqd8yrvccc-godot4-mono-4.4-stable/bin/.godot4-mono-wrapped"  "$@"
```

Maybe look for other environment variables that could have an effect on dotnet/clr?  It sounds like it's trying to use an unpatched dotnet runtime.  

Running with `--verbose` might be interesting too.
