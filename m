From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Issue: avante-nvim plugin unable to find dependencies
Date: Sat, 07 Dec 2024 21:28:04 +0000
Message-ID: <362833.c2525315875@nixpkgs.nixlore.dev>
In-Reply-To: <362833@nixpkgs.nixlore.dev>
References: <362833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362833#issuecomment-2525315875
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the issue is in the `avante` healthcheck.

The check uses the `package.loaded` table to search for required plugin names:
https://github.com/yetone/avante.nvim/blob/4464b7f4ae26254cd506a354284a02129941e244/lua/avante/health.lua#L10-L23
https://github.com/yetone/avante.nvim/blob/4464b7f4ae26254cd506a354284a02129941e244/lua/avante/utils/init.lua#L28-L32

For me `:lua print(vim.inspect(package.loaded, { depth = 1 }))` shows some entries from all the required packages. I guess it indicates that they are actually loaded.
But the table doesn't contain entries with the exact names expected by `avante`.
