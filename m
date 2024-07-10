From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.middleclass: build from lua package; vimPlugins.{animation,windows}-nvim: fix deps
Date: Wed, 10 Jul 2024 12:21:19 +0000
Message-ID: <312311.c2220371961@nixpkgs.nixlore.dev>
In-Reply-To: <312311@nixpkgs.nixlore.dev>
References: <312311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312311#issuecomment-2220371961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I rebased to nixos-unstable where #319325 exists, but unfortunately putting `luaPackages.middleclass` to the dependencies of `windows-nvim` and `animation-nvim` doesn't fix the issue. The reason for this is the original `middleclass` lua package has a different folder structure than what nvim expects, that's why the creator of `windows.nvim` [forked middleclass](https://github.com/anuvyklack/middleclass?tab=readme-ov-file#notes-about-this-fork). I think this PR is fine as it is now.
