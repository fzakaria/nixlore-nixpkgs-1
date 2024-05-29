From: "elmomk" <elmomk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: neovim-fhs
Date: Wed, 29 May 2024 21:36:13 +0000
Message-ID: <281219.c2138303101@nixpkgs.nixlore.dev>
In-Reply-To: <281219@nixpkgs.nixlore.dev>
References: <281219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281219#issuecomment-2138303101
X-GitHub-Login: elmomk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to run codeium ( AI copilot thingy). To get it to work in vscode i had to get the fhs version so nvim would be cool

@rrekaF The codeium plugin for neovim has a wrapper option specifically for this usecase: https://github.com/Exafunction/codeium.nvim?tab=readme-ov-file#options

*wrapper: the path to a wrapper script/binary that is used to execute any binaries not listed under tools. This is primarily useful for NixOS, where a FHS wrapper can be used for the downloaded codeium server.*

You can choose between a variety of wrappers as mentioned on:
https://discourse.nixos.org/t/how-to-make-nixos-so-easy-that-people-can-be-productive-up-front-without-having-to-first-learn-the-nix-language/5625/10
Steam-run is the easiest to get working out of the gate. Might not be the best solution, but codeium works :)

My nvim lazy config:
```
  {
    "Exafunction/codeium.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "hrsh7th/nvim-cmp",
    },
    opts = {
      wrapper = 'steam-run',
    },
},

```
