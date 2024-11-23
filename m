From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use the module system to eval neovim configuration
Date: Sat, 23 Nov 2024 23:10:30 +0000
Message-ID: <358552.c2495683148@nixpkgs.nixlore.dev>
In-Reply-To: <358552@nixpkgs.nixlore.dev>
References: <358552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358552#issuecomment-2495683148
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so basically you write nixos module options (some could be copy/pasted from https://github.com/nix-community/home-manager/blob/92fef254a9071fa41a13908281284e6a62b9c92e/modules/programs/neovim.nix#L16) and you check the wrapper values against these options via `evalModules`. The options dont appear in `man configuration.nix` but nix is going to check the wrapper values and can give better messages when a value is of the wrong type for instance.

Maybe it's overengineering that only increases eval time. I am not a 100% sure my suggestion is a good idea (like the other ones xD).
My concern is mostly about the "plugins" argument of the wrapper. It's a list of plugins with each plugin having optional settings like "optional" and "config". I am afraid this can be hard to use for users of the wrapper, especially as I would like the new wrapper to become the standard one (ie, be the one we advise in the nixpkgs documentation) for neovim.
