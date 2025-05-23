From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Fri, 23 May 2025 12:40:37 +0000
Message-ID: <320528.c2904292666@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2904292666
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix master and hopefully Nix 2.30 will have support for call stack sampling profiling (see [NixOS/nix#13220](https://github.com/NixOS/nix/pull/13220)). It should already be useful for the purposes of profiling nixpkgs eval at scale. The stack trace doesn't yet include the package name in `derivationStrict` calls, but hopefully that is something we could work on without skewing the eval too much.
> 
> I encourage interested parties to give that feature a try and see what you can dig up.

Cool stuff! I used it to profile my system:

```console
nix run github:NixOS/nix/4cc312a6e1911220b3c913c3d5f40f8dbf448a4a -- eval --no-eval-cache $HOME/dotfiles#nixosConfigurations.$(hostname).config.system.build.toplevel --option eval-profiler flamegraph
nix shell nixpkgs#flamegraph --command flamegraph.pl nix.profile > nix.profile.svg
xdg-open nix.profile.svg
```

It's hard to make sense of the output currently (as a somewhat end-user), it mostly consists of nixpkgs lib functions and primops, I'm looking forward to seeing the package names :)
