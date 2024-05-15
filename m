From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Wed, 15 May 2024 13:59:16 +0000
Message-ID: <302442.c2112627196@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2112627196
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in staging-next, I mentioned lua fixes that helped with a neovim solution but not that it would contain a neovim fix.
Because I wanted to quickly fix it in my fork I just go through the deps and add them to the lua environment seen by neovim:
https://github.com/teto/nixpkgs/blob/1726887536c7fce3c877839100267cbae6d330f1/pkgs/applications/editors/neovim/wrapper.nix#L150 . It works but I am not sure it's the correct answer: this info should already be available in the lua hook. I tried to add LUA_PATH and LUA_CPATH in the neovim wrapper but seems like the lua hook does not look into propagatedBuildInputs (it should!) so it was useless for luasnip.

I was probably too optimistic for getting this into the release :/ I dont have much time in the upcoming days and it's delicate as it could break home-managers' implementation as well.
