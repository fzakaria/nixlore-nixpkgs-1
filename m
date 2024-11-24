From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Remove the nvim-cmp dependency on cmp-sources
Date: Sun, 24 Nov 2024 21:49:40 +0000
Message-ID: <358809.c2496252323@nixpkgs.nixlore.dev>
In-Reply-To: <358809@nixpkgs.nixlore.dev>
References: <358809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358809#issuecomment-2496252323
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it would create problems for #352277. Maybe count this as edge-case, for which you have to use an overlay? It feels counter-intuitive to remove cmp from dependencies for plugins that were initially created for cmp, because of some another plugin that also implements cmp module.
> 
> The overlay would be something like this:
> 
> ```nix
> final: prev:
> {
>   vimPlugins = prev.vimPlugins // {
>     nvim-cmp = final.vimPlugins.blink-cmp;
>   };
> }
> ```

It would just be a note about why we have to ignore it, I already thought about it for another plugin that has a requirement for `nvim-web-devicons` but `mini.icons` can be used instead.
