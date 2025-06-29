From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Make it possible to configure using Lua
Date: Sun, 29 Jun 2025 14:41:49 +0000
Message-ID: <410308.c3016759723@nixpkgs.nixlore.dev>
In-Reply-To: <410308@nixpkgs.nixlore.dev>
References: <410308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410308#issuecomment-3016759723
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change introduces a breaking change for [users](https://github.com/search?q=lang%3Anix+luaRcContent&type=code) who pass `luaRcContent` directly to `makeNeovimConfig`.

Their Lua configuration will no longer be loaded without any warning or error message.
This is particularly problematic because users won't immediately know why their Neovim configuration stopped working.
