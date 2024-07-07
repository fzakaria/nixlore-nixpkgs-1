From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less error on default configuration if missing vim on path
Date: Sun, 07 Jul 2024 19:00:59 +0000
Message-ID: <319128.c2212539641@nixpkgs.nixlore.dev>
In-Reply-To: <319128@nixpkgs.nixlore.dev>
References: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2212539641
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is also causing issues when your installed "vim" is neovim (i.e., you use `programs.neovim.vimAlias = true` in home-manager), as vimcolor relies on options that are not available in neovim. Viewing certain files will give:

```
vim returned an error code of '1'
vim wrote this error output:
vim: Unknown option argument: "-RXZ"
More info with "vim -h"
```
