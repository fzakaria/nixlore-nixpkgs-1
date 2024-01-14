From: "dpatterbee" <dpatterbee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-ls does not have up-to-date script files
Date: Sun, 14 Jan 2024 20:12:04 +0000
Message-ID: <276573.c1891060248@nixpkgs.nixlore.dev>
In-Reply-To: <276573@nixpkgs.nixlore.dev>
References: <276573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276573#issuecomment-1891060248
X-GitHub-Login: dpatterbee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue here is that we build `elixir-ls` using the [deprecated `.ez` based release system.](https://github.com/elixir-lsp/elixir-ls#building-and-running) which doesn't seem to have added the fish launch script. I believe this is also the issue that we can't build `elixir-ls` with elixir 1.16 either, as the old build system makes use of a function removed in elixir 1.16.

I don't know how complex the fix is here, it could be as simple as appending a `2` to [this line](https://github.com/NixOS/nixpkgs/blob/2776c7306b0501382d1b37354cfa0a88e152d109/pkgs/development/beam-modules/elixir-ls/default.nix#L40), but I feel like all of those substitutions would need double checked.
