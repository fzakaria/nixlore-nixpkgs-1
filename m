From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 03:03:34 +0000
Message-ID: <319325.c2167126546@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2167126546
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont know enough around the lua packaging to know if you missed something but its clear enough that I can at least read it. I locally cloned your fork for the lua updates, and locally added your wrapper changes to nixCats and it builds so, all good for me. I do have to copy in the changes to wrapper.nix though into nixCats when you push this and it hits live because i needed to do some hackery to install multiple versions of neovim XD it works without the copy, i.e. is backwards compatible in nixCats' case, but I would also like to add the new feature :) Just saying I am happy with it as long as no one finds anything missing, I havent necessarily done the most thorough job testing it yet

Edit: actually, I do have 1 nitpick. In the wrapper.nix file we should maybe guard the search with an if check like the following in cae someone is using an old neovim version but the new wrapper or something due to using the module from unstable but the neovim from stable or something

Also why do we get neovim's lua. that just gives people the opportunity to pass in a lua that doesnt have the update. It doesnt matter if it matches the lua in neovim does it? We just need it for the utils file? From my basic experimentation it doesnt seem to need to match but i could be missing something.

If it doesnt matter we should instead make use of the callPackage to just get luajit provided to us in the arguments to wrapper.nix file when we import it.

```bash
           # luajit straight from nixpkgs maybe, if it doesnt need to match
        if [ -f ${luajit}/nix-support/utils.sh ]; then
          echo "Looking for lua dependencies..."
          source ${luajit}/nix-support/utils.sh
          if [ which _addToLuaPath ]; then
            # New Way
          else
            # old way
            makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
          fi
        else
          # old way
          makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
        fi

```
