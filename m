From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Sat, 06 Apr 2024 21:34:09 +0000
Message-ID: <295846.c2041210692@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2041210692
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought we have to set YAZI_CONFIG_HOME in the wrapper and this overrides the default config files. So if the plugins are installed with the wrapper then the config also needs to be set with the wrapper.
 
This could be seen as an advantage, i.e, you get a pure config. but I recognize this can be a bother. Isn't it the same with this PR ? aka if you set files in YAZI_CONFIG_HOME = /etc/yazi then yazi will ignore the files in $XDG_CONFIG_HOME/yazi ?

There is a similar issue with the neovim wrapper.
The wrapper could (in impure mode, if we ever want that) generate an init.lua file that chain loads the one in $XDG_CONFIG_HOME ?
