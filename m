From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 10 Nov 2024 19:10:27 +0000
Message-ID: <352277.c2466850360@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2466850360
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are several plugins that have busted tests which we dont run (rest.nvim/neorg etc) 

Plugins, that have tests, are exceptions. Most of the vim plugins are just a few lua files and smoke test is fine for them.

Also, writing our own tests for a plugin, is a lot of work. If we could implement a better solution for specific situations (e.g. automatic testing for colorschemes), we should prefer it instead of `nvimRequireCheck`.

> I am also afraid of false negatives.

`nvimRequireCheck` is a simple smoke testing tool, which doesn't have to catch all problems, but only minor ones (e.g. missing dependency), that are easy to miss in a review. 

I wouldn't want to force contributors to write tests for every single plugin, smoke test is fine for most of them.
