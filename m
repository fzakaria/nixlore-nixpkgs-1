From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: SDL2 (2.32.0)
Date: Fri, 07 Mar 2025 02:33:06 +0000
Message-ID: <387783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387783
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Use staging-next, build SDL2 (or ffmpeg 7.x for example). 

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291897308

### Relevant log output

```console
>   CC     build/SDL_x11events.lo
       > /build/source/src/audio/pipewire/SDL_pipewire.c: In function 'node_event_info':
       > /build/source/src/audio/pipewire/SDL_pipewire.c:593:37: error: passing argument 1 of 'pw_node_enum_params' from incompatible pointer type []
       >   593 |             pw_node_enum_params(node->proxy, 0, info->params[i].id, 0, 0, NULL);
       >       |                                 ~~~~^~~~~~~
       >       |                                     |
       >       |                                     struct pw_proxy *
       > In file included from /nix/store/b6w73l9vz23b6y5gyw1dw6av6a2s4xwv-pipewire-1.4.0-dev/include/pipewire-0.3/pipewire/pipewire.h:30,
       >                  from /build/source/src/audio/pipewire/SDL_pipewire.h:28,
       >                  from /build/source/src/audio/pipewire/SDL_pipewire.c:29:
       > /nix/store/b6w73l9vz23b6y5gyw1dw6av6a2s4xwv-pipewire-1.4.0-dev/include/pipewire-0.3/pipewire/node.h:208:58: note: expected 'struct pw_node *' but argument is of type 'struct pw_proxy *'
       >   208 | PW_API_NODE_IMPL int pw_node_enum_params(struct pw_node *object,
       >       |                                          ~~~~~~~~~~~~~~~~^~~~~~
       > make: *** [Makefile:686: build/SDL_pipewire.lo] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/df3vzmr09ywv0wqvh7rxhn81z32jfppk-SDL2-2.32.0.drv'.
error: 1 dependencies of derivation '/nix/store/iz3dsaizyqxdm34ficn1qk78gqsbkm16-ffmpeg-7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4gc3fdgj59djjxk18crlg9qhqyjzz7mb-ffmpeg-full-7.1.drv' failed to build
error
```

### Additional context

Unfortunately I need staging-next for rust 1.85 and wayland protocols 1.41 for the asahi fork of mesa. This issue seems to be fixed [upstream in the SDL2 branch](https://github.com/libsdl-org/SDL/commit/6be87ceb33a9aad3bf5204bb13b3a5e8b498fd26), but it is not present in a release. Alternatively, maybe it would be time to try moving to sdl2-compat since it is receiving more attention? I'm curious to know what the status of that is right now.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05.20250306.520bf50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/870ybjyqgplgjg8jpkmny0a8i1h0ff5l-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387783
