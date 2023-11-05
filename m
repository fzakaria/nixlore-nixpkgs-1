From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 15:02:19 +0000
Message-ID: <261103.c1793761781@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793761781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me go on a siderant: I am not a fan of those vim distribs because IMO they sidestep the issue, a (GUI) tool that can help generate a proper neovim config aka sthg like https://github.com/teto/vim-config . Nevertheless they are a good way for newbies to show what is possible.

I use LunarVim because I don't want to have to think too hard about all the boilerplate, and it has a decent-sized community. The idea that I can just add `lunarvim` to `systemPackages` and have almost everything I want in an editor is very appealing to me.

> These distribs make even less sense on nixpkgs IMO because one of their major business is to install software but nix makes it even more reliable.

I hear you, but for something as dynamically personalised as an editor, I appreciate the happy medium that a LunarVim configuration provides in declarativeness, lack of extra fiddling, and rapid iteration. Of course, my opinion is very liable to change. :P

> I expect people to run lvim because they want something convenient they dont have to fiddle too much with. In that context, I think it makes sense to lean on providing more software rather than less. I would provide cargo for instance (not in the global PATH, just visible from neovim by wrapping neovim with cargo in its PATH like home-manager does in `programs.neovim.extraPackages`)

I definitely agree that the whole point is to provide a frictionless, friendly out-of-the-box experience; I've been pulled back and forth on this, but I do think including Cargo and npm by default aligns with this philosophy. Is there any problem with the way I'm currently including runtime dependencies by calling `wrapProgram` on `lvim`? Users can override `buildInputs` with their own additional packages if they need, or they can pass in their own wrapped version of `neovim`.
