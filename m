From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Wed, 17 Jul 2024 09:30:14 +0000
Message-ID: <312050.c2232860586@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2232860586
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ha I see. The updater uses a fork of luarocks: https://github.com/nix-community/luarocks-nix
There is no stable version, just the scm version: https://luarocks.org/modules/neorocks/animation.nvim which is why the converter doesn't find a version. Passing `--dev` works:
```
$ luarocks nix animation.nvim --dev
Error: fetchgit does not support fetching the latest revision
Call to nurl --indent 2 https://luarocks.org/dev/animation.nvim-scm-1.rockspec failed with status: 256
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:anuvyklack/animation.nvim/fb77091ab72ec9971aee0562e7081182527aaa6a
Call to nurl --indent 2 https://github.com/anuvyklack/animation.nvim failed with status: 0
{ buildLuarocksPackage, fetchFromGitHub, luaOlder, middleclass, toto }:
buildLuarocksPackage {
  pname = "animation.nvim";
  version = "scm-1";
  knownRockspec = ().outPath;
  src = fetchFromGitHub {
    owner = "anuvyklack";
    repo = "animation.nvim";
    rev = "fb77091ab72ec9971aee0562e7081182527aaa6a";
    hash = "sha256-KyFzPI2B0ioIABnhC6MwaHYLcuUzSqCsmcGpMei4XXk=";
  };

  disabled = luaOlder "5.1";
  propagatedBuildInputs = [ middleclass ];

  meta = {
    homepage = "https://github.com/anuvyklack/animation.nvim";
    description = "An OOP library to create animations in Neovim.";
    license.fullName = "MIT";
  };
}
```

Not sure how to fix that properly in the nixpkgs luarocks updater though. Let me get back to you after work. For now you can put that definition in lua/overrides.nix to unblock you and I will fix that in follow up PRs.
