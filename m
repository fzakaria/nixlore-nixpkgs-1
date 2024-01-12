From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.image-nvim: correct magick dependency
Date: Fri, 12 Jan 2024 10:20:14 +0000
Message-ID: <279564.c1888821764@nixpkgs.nixlore.dev>
In-Reply-To: <279564@nixpkgs.nixlore.dev>
References: <279564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279564#issuecomment-1888821764
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM however I'm not sure what caused it to break in the first place

The vim plugin broke because `image.nvim` [has been added to the repo of luarocks plugins](https://luarocks.org/modules/3rd/image.nvim).
Hence, the lua packages update script has automatically added it to the `luaPackages` set as `luaPackages.image-nvim`.
However, this automatically created packages has never worked because it depends on `luaPackages.magick` which is broken (only `luajitPackages.magick` works).

Then, because `luaPackages.image-nvim` now exists, the vim plugin update script has [automatically shifted](https://github.com/NixOS/nixpkgs/blob/af5cf87674629f5afaffd2a4600dc8e020dc073f/pkgs/applications/editors/vim/plugins/update.py#L101) [from `buildVimPlugins` to `buildNeovimPlugins`](https://github.com/NixOS/nixpkgs/blob/af5cf87674629f5afaffd2a4600dc8e020dc073f/pkgs/applications/editors/vim/plugins/update.py#L118) for `vimPlugins.image-nvim` and made it depend on `luaPackages.image-nvim`.
This patch fixes/unbreaks `luaPackages.image-nvim` which lets the vim plugin build fine too.
