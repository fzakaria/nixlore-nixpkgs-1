From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: add vimPlugins.img-clip-nvim dependency
Date: Wed, 05 Mar 2025 20:06:19 +0000
Message-ID: <387283.c2701950448@nixpkgs.nixlore.dev>
In-Reply-To: <387283@nixpkgs.nixlore.dev>
References: <387283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387283#issuecomment-2701950448
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jaredmontoya can you provide context about how you had that issue before? img-clip is an optional dependency and you shouldnt have issues but looks like theres an issue with it im trying to debug

My nixvim avante configuration is pretty much default apart from configuring LLM backends and a file picker provider(telescope).

Just like I described, I updated nixpkgs and my avante version jumped straight from the one that did not need img-clip as a dependency to the one that now does.

Like you said, avante's README.md says that img-clip is supposed to be optional, but for some reason it is not and causes an error.
The error happens on neovim startup.

I think that this can be caused by avante.nvim accidentally trying to use img-clip and failing when it is not found even if it should use some fallback instead when that happens.
