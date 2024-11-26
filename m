From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Tue, 26 Nov 2024 22:37:50 +0000
Message-ID: <359304.c2502080703@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#issuecomment-2502080703
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know a couple distros that are moving towards a plugin based distribution to leverage the way users actually manage their configs instead of the overhead and complexity of doing it outside your plugin manager.

Can we confirm that this is also the case for SpaceVim? Looking at the install script and the GitHub repo, it looks to me like this is not the case here.
Someone should test it by comparing the nix package and a non-nix SpaceVim install.

> but there are overrides added to fix check failures in

The `nvimRequireCheck` can help detect missing Lua dependencies of a Lua package, but it's not enough to confirm that a package (which is not unlikely to be more than just a Lua package) is working.
For example SpaceVim has quite a few non-standard directories that you won't find in `:h runtimepath`.
I'm assuming there's a reason for those to exist.

> I'm not sure I see the benefit in just removing instead of redirecting to use the vim plugin that is being updated.

My concern is that we appear to be redirecting to a "`vimPlugin`" that doesn't work as expected.
