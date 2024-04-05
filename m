From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeNeovimConfig: add support for passthru lua plugin dependencies
Date: Fri, 05 Apr 2024 14:38:05 +0000
Message-ID: <301573.c2039966816@nixpkgs.nixlore.dev>
In-Reply-To: <301573@nixpkgs.nixlore.dev>
References: <301573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301573#issuecomment-2039966816
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is known issue that transitive lua dependencies are not taken into account by the wrapper. Dependency resolution should not be done via passthru hacks. I am trying to come up with something better but I need some time to get it right (checking how I can make it work with home-manager too).

Regarding the premise

> This addition makes it possible to specify Lua package dependencies directly on a Neovim plugin even when the plugin can't be built as a Lua package itself.

I would say this needs to be made a lua plugin (buildNeovimPlugin) then or the lua dependencies should be listed as proper inputs (probably wont work because of the bug I mentioned before)

using passthru would be interesting to add vim config necessary for the plugin to work, there are issues already open about this
