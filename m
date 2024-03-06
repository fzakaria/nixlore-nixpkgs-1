From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 18:41:59 +0000
Message-ID: <286822.c1981551075@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981551075
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I havent pushed my latest changes so not to override the CI but turns out we had almost every LUA_PATH wrong.
I found a better way to generate a valid default LUA_PATH, aka patch LUA_ROOT instead of patching all the rests. It's much simpler and robust and revelead our values were quite bad ^^'' . 
My last problem is that now that I include `./?.lua` in the pattern, the setup hook includes every derivation in LUA_PATH because of
```
local topDir="${absPattern%%\?*}" 
```
Once this is fixed we are good to go.

@lolbinarycat unrelated to this PR but mentioning this in case you haven't noticed but the propagatedBuildInputs are not added to LUA_PATH as it should. loadFromPropagatedInputs is never called pkgs/development/interpreters/lua-5/wrap.sh . This will be my next task since it's now hitting me when developing  https://github.com/nvim-neorocks/rocks.nvim/
