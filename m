From: "johannlejeune" <johannlejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Sun, 05 May 2024 13:51:58 +0000
Message-ID: <302570.c2094817942@nixpkgs.nixlore.dev>
In-Reply-To: <302570@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#issuecomment-2094817942
X-GitHub-Login: johannlejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I just tried updating my system and stumbled upon a cryptic error mentioning this pkg :
```
error: The option `user' in module `/nix/store/<my configuration>-source' would be a parent of the following options, but its type `attribute set' does not support nested options.
        - option(s) with prefix `user.services' in module `/nix/store/<nixpkgs>-source/nixos/modules/services/networking/jotta-cli.nix'
```
Turns out this is the first pkg in nixpkgs that declares the `user` option, if I'm not mistaken.
My configuration is based on https://github.com/hlissner/dotfiles which already declares the `user` option as an alias for `users.<username>` (see https://github.com/hlissner/dotfiles/blob/089f1a9da9018df9e5fc200c2d7bef70f4546026/modules/options.nix#L7).
Of course, I'm not asking to change anything in this pkg here, but https://github.com/hlissner/dotfiles are pretty popular and I bet a lot of people will get a similar error when trying to update their system so it's more of a heads up 🙈
🫡
