From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-tinygit: init at 2025-03-30
Date: Mon, 31 Mar 2025 12:04:26 +0000
Message-ID: <394884.c2766019790@nixpkgs.nixlore.dev>
In-Reply-To: <394884@nixpkgs.nixlore.dev>
References: <394884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394884#issuecomment-2766019790
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the module `` fails at `require`ing with:
```
E5108: Error executing lua ...cope.nvim-scm-1-unstable-scm-1/lua/telescope/pickers.lua:5: module 'plenary.async' not found
```
even though I added `telescope-nvim` to `dependencies`.
For context, `plenary-nvim` is a dependency of `telescope-nvim`.

Interestingly, adding it to `checkInputs` instead solves the issue. So it might suggest that `dependencies` is not propagating dependencies correctly.

cc @MattSturgeon @khaneliman @mrcjkb @teto
