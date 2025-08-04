From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 04 Aug 2025 11:30:54 +0000
Message-ID: <372170.c3150233187@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-3150233187
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Modules_ aren't exactly _overriding_, so I don't know if it's the right place, but I haven't tried it.

It's designed for derivations and overlays, but there's apparently an operating system named based on it named sixos. I couldn't find any examples earlier, but [here's one](https://codeberg.org/amjoseph/six-demo/src/branch/master/site/hosts/demo/default.nix).

I do agree that it's probably not a good suit here, but I found it interesting. Both the NixOS module system and overlays/Nixpkgs do (in my mind at least) use fixed points, but the NixOS module system has better syntax and looks more beginner-friendly. One downside is that there is only a number representing ordering and AFAIK you can't update a value like you would with overlays (e.g. override a package based on the old version and copy the old version into another attribute).

Eval costs and verbose error messages are another thing.

> > How do you specify dependencies on things that aren't managed by the current NixOS instance?
> 
> Currently we don't. Three possible solutions:
> - Services should be robust to failure of external dependencies. Otherwise your distributed system gets weaker and harder to manage with every service you add. (Local services are just a "special" case of _distributed_ in this context, and not special at all when it comes to this aspect.) Startup can be seen as just the resolution of the previous failure to be available. => Make the service implementation keep trying instead of giving up.
> 
> - Use more of the optional systemd options. More unit types can be forwarded by this NixOS integration (`system.services` etc).
> - Write NixOS services and such. We could argue that some things relate between a service and the system, and are not an intrinsic part of the modular service. This would seem unsatisfying, but maybe modular services are just a small piece in the puzzle.
> 
> > Seeing as modifying global state is disallowed
> 
> :+1: That is definitely an important aspect of this system. I assume you mean host-global, and that would be the domain of normal NixOS modules; those model a whole host.
> Something is only "global" when the host isn't considered part of the data model.

If I was being unclear, global state was referring to NixOS system-wide configuration. Submodules can't by themselves affect anything outside the submodules.

Modularity in services here could mean that you can run them *without* the static global state. See [services-flake](https://github.com/juspay/services-flake) and [Devenv services](https://devenv.sh/services/).

There's also [wrapper-manager](https://github.com/viperML/wrapper-manager) that takes everything even further by putting configuration into wrappers. I personally wouldn't use it with daily desktop programs because they wouldn't be able to see configuration changes. Or.. I guess I do use Nixvim with its wrapper so I have to restart Neovim when I make changes...

I think we might want to keep this reloadabilty in mind, because some services like Nginx support it too.

> > Could this be expanded to support systemd's `DynamicUser`? I.e. don't create a user.
> 
> We might want to make that the default setting, perhaps?

I agree! For most services, there are no downsides and without service users everything is even more modular.

> > Also let's use abstractions and FHS as much as we can: e.g. [systemd's `StateDirectory`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=).
> 
> SGTM. If other process manager integrations can also provide a degree of compatibility with features like that, we could even make them part of the portable interface.

I'm thinking we could even make this the default and give modules parameters with the state, cache (if enabled), etc. directories.
