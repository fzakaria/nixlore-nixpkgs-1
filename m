From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sat, 04 Nov 2023 10:49:19 +0000
Message-ID: <261103.c1793410319@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793410319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LunarVim (mason.nvim) will automatically pull `lua-language-server` out of the box as soon as a Lua file is opened; this will happen for virtually every user since the configuration is in Lua. However, the mason.nvim installation is not functional, as the Nixpkgs derivation does some [extra stuff](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/tools/language-servers/lua-language-server/default.nix) to make things work. I'm solving this by adding `lua-language-server` manually and giving our version priority by causing the mason.nvim binary path to be appended rather than prepended. This will also allow users to easily override any other language server binaries causing problems.
