From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.tsc-nvim: init at 2024-08-14
Date: Thu, 21 Nov 2024 13:35:16 +0000
Message-ID: <357769.r2451404285@nixpkgs.nixlore.dev>
In-Reply-To: <357769@nixpkgs.nixlore.dev>
References: <357769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357769#pullrequestreview-2451404285
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Is it kosher that it's making so many seemingly unrelated changes? I freshly rebased from upstream before running the update command
>
> TL;DR is it normal to just update the vimPlugins in general when just adding a specific one?

A feature for updating individual plugins is WIP, see https://github.com/NixOS/nixpkgs/pull/336137. For now, please remove all unrelated changes manually

This plugin depends on `tsc`, it is probably a good idea to patch it like here:
https://github.com/NixOS/nixpkgs/blob/3745f505bd20f65c2d71c345c919ef0fb83e1201/pkgs/applications/editors/vim/plugins/overrides.nix#L1489-L1495
Lines, where `tsc` is used:
https://github.com/dmmulroy/tsc.nvim/blob/82c37ebfe45d30763db6f45b54e18f1e485bb52c/lua/tsc/utils.lua#L19
