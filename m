From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Sat, 03 Jan 2026 19:42:08 +0000
Message-ID: <282927.c3707306154@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-3707306154
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I think I figured out the cause of the issue/bug. The use of lib.unique (in vimUtils.packDir) when creating the pack dir filters out all nvim-treesitter pkgs but one. The multiple instances of nvim-treesitter compare equally because the grammars are specified via passthru. So, you end up with a more-or-less random collection of grammars depending upon which vim plugins you use/install (unless there is no more than one plugin specifying grammars).

This is nasty :o I am not clear what are the advantages of `withPlugins` ? smaller rtp (runtimepath) for speedup ? With the latest nvim-treesitter changes, you should be able to install the grammars without the `withPlugins`. If there is a performance hit, I think I've seen past complaints about the long rtp so we may change the wrapper to symlinkJoin all plugins together.
