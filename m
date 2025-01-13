From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Mon, 13 Jan 2025 13:50:44 +0000
Message-ID: <373090.rc1913222965@nixpkgs.nixlore.dev>
In-Reply-To: <373090.rc1912945949@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.rc1912945949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1913222965
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3772,10 +3779,12 @@
>    "what-if-your-favourite-vim-plugin-isnt-already-packaged": [
>      "index.html#what-if-your-favourite-vim-plugin-isnt-already-packaged"
>    ],
> -  "vim-plugin-specificities": [
> -    "index.html#vim-plugin-specificities"
> +  "neovim-plugin-specificities": [
> +    "index.html#neovim-plugin-specificities",
> +    "neovim-plugin-specificities#vim-plugin-specificities"

maybe ? Because I had seen the PR about the redirection and all I had an idea of what was going on, otherwise I think the feedback would have surprised me more. I understand the idea behind the redirects but as a maintainer it's one additional hurdle to contribute to the doc and the UX frustrated me quite a bit. I spent more time trying to work out the redirections rather than the doc changes. Note that I contribute to the doc reluctantly as a last resort so I am already grumpy by then ^^'
First I think the errors should give a bit of context otherwise these errors popup without explanation.
I dont know how hard that is but if we could use `redirects.jsonc` instead of `redirects.json`, one could document the format a bit at the top of the file and document the redirects later (it might not matter much though).
the redirects executable differentiate between `rename` and `moved` content but it seemed articial. I believe this are no checks on the input arguments ? several times I ended up with wrong anchors or duplicates. 
Is there any other possible value for path than "index.html" ? else we could default to that.
