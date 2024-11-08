From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Fri, 08 Nov 2024 10:44:39 +0000
Message-ID: <354029.c2464382488@nixpkgs.nixlore.dev>
In-Reply-To: <354029@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2464382488
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening this PR for review. This should be a good first version since it has most of the basic features implemented and can be used to manage your system (with caveats, see the warnings below). Also, it should have enough for other people to look at the code and start hacking (help is welcome to implement the remaining features, especially the remote part).

Of course there are lots of things to do yet:
- Missing features: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2461039842
- Port our current `nixos-rebuild` tests to `nixos-rebuild-ng`
- Documentation
- Changes to the module system to allow people to opt-in for the changes
- Migration plan?

However this is still a good step. It is possible to use it as-is, so for early adopters that want to test and report issues I think this a good start. You need to understand the limitations though:
- For now we will install it in `nixos-rebuild-ng` path by default, to avoid conflicting with the current `nixos-rebuild`. This means you can keep both in your system at the same time, but it also means that a few things like bash completion are broken right now
- `_NIXOS_REBUILD_EXEC` is **not** implemented yet, so different from `nixos-rebuild`, this will use the current version of `nixos-rebuild-ng` in your PATH to build/set profile/switch, while `nixos-rebuild` builds the new version (the one that will be switched) and re-exec to it instead. This means that in case of possible bugs the only way that you will get them is after you switch to a new version
- `nix` bootstrap is also **not** implemented yet, so this means that you will eval with an old version of Nix instead of a newer one. This is unlikely to cause issues, because the build will happen in the daemon anyway (that is only changed after the switch), and unless you are using bleeding edge `nix` features you will probably have zero problems here. You can basically think that using `nixos-rebuild-ng` is similar to running `nixos-rebuild --fast` right now
- Ignore any performance advantages of the rewrite right now, because of the 2 caveats above
- `--target-host` and `--build-host` are not implemented yet and this is probably the thing that will be most difficult to implement. Help here is welcome
- Bugs in the profile manipulation can cause corruption of your profile that may be difficult to fix, so right now I only recommend using `nixos-rebuild-ng` if you are testing in a VM or in a filesystem with snapshots like btrfs or ZFS. Those bugs are unlikely to be unfixable but the errors can be difficult to understand. If you want to go anyway, `nix-collect-garbage -d` and `nix store repair` are your friends
