From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-lsp: fails to run on x86_64-linux
Date: Tue, 01 Apr 2025 12:20:43 +0000
Message-ID: <386606.c2769178037@nixpkgs.nixlore.dev>
In-Reply-To: <386606@nixpkgs.nixlore.dev>
References: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606#issuecomment-2769178037
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah! Thanks [@spk](https://github.com/spk) ~ I mistakenly thought that `unstable` is just trailing behind `master` very closely. Sorry for this.

Hey @bow no worries glad I could help.

> What I also don't understand:
> 
>     * Why is bundle still run? Does this mean it's not detecting that these dependencies are already available in `/nix`?

I think it must be related with the way ruby-lsp works internally with Gemfiles cf https://github.com/Shopify/ruby-lsp/blob/cf8dfafe8e1abf753ae21a69e2a8a1fa1fac6fe5/lib/ruby_lsp/setup_bundler.rb#L325
> 
>     * Why does it still install things in my home directory? `GEM_PATH` points only to directories under `/nix`:

It must comes from the default gem paths you can try to check whats the output of `gem env`.

For the error itself I don't think its related to this issue so we could create a new one? not sure how to solve it tho.
