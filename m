From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Thu, 18 Jul 2024 16:48:41 +0000
Message-ID: <312050.c2237068117@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2237068117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is getting a little out of scope of the original issue, maybe you should create a new one for generally refactoring neovim plugins made in lua.

haha thanks for keeping up with me till then. The positive aspect is you can now install via lazy and rocks.nvim with dependencies managed xD
And the doc definitely needs updating.

As for your problem, callPackage accepts a function followed by the overrides to pass to that function (typically `{}`), you forgot to pass the overrides. See how readline does it https://github.com/NixOS/nixpkgs/blob/dd3f6561ce930ba2e024e6cf4072a10911932d48/pkgs/development/lua-modules/overrides.nix#L746
