From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add ddc.vim and related plugins
Date: Sat, 24 Aug 2024 09:35:32 +0000
Message-ID: <293289.c2308267495@nixpkgs.nixlore.dev>
In-Reply-To: <293289@nixpkgs.nixlore.dev>
References: <293289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293289#issuecomment-2308267495
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do indirectly!

`denops-vim` depends on `deno` [here](https://github.com/NixOS/nixpkgs/blob/f000d7063413ad275ec262c037f62b258d836eb3/pkgs/applications/editors/vim/plugins/overrides.nix#L669-L674), `ddc-vim` depends on `denops-vim`, and all of these depend on `ddc-vim`.

I could explicitly add the `denops` dependency for all of them as well, but I believe as-is they'll always pull in deno via denops.
