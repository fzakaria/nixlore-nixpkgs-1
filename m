From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 23:32:22 +0000
Message-ID: <352277.c2504977027@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2504977027
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did originally intend for it to not require succeeding all checks so that we could phase in the implementation... but after refining the lua file matching and handling all of the existing plugins, it didn't feel like it would be too difficult for anyone wanting to add plugins to figure out errors. I tried adding comments to every skip to explain why you would be skipping a module. If others agree they'd rather not implement the require all success, similar to the thought in https://github.com/NixOS/nixpkgs/pull/358587/files#r1861307945, I wouldn't be opposed to pulling it out so the nvimSkipModule isn't a hard requirement, yet. But, I do like the current implementation for making these plugins feel like proper nixpkgs derivations that require an understanding of the build and runtime requirements of each plugin.
