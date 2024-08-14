From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Wed, 14 Aug 2024 14:47:06 +0000
Message-ID: <332580.c2289023402@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2289023402
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > they could already find the queries before this pr went through and now some things are having trouble finding them because of this change.
> 
> What does this refer to? WithAllGrammars? Or? I’m 100% sure that it could not move queries for tree sitter grammars not coming from nvim-treesitter, that’s why I opened the PR. I do believe you that something goes wrong but I still don’t know what and nobody made it clear yet.
> 
> As I said, I don’t know what is the problem so if you had something working before and now it doesn’t, feel free to revert but then all the other tree sitter grammars won’t be working, again.

I mean, before this change went through, the grammars seemed to work just fine is what im saying. you say "all the other grammars won't be working, again" but they seemed to work just fine before this change? Despite them not being in the directory, they seemed to still be able to find the queries.

nixCats UNDOES this change by grabbing only the parser once again, and the queries work fine, despite not being where you would expect.

 I think it is capable of following symlinks or something because it was definitely able to find the queries before despite them not being present directly
 
I have this
 
 pack/myNeovimPackages/start/vimplugin-treesitter-grammar-ALL-INCLUDED/parser
 
 Which contains a bunch of these
 
 perl.so -> /nix/store/qjkc0waiiapjlx07c7f26jaky0fx0r20-perl-grammar-0.0.0+rev=3a21d9c/parser
 
 jsonc.so -> /nix/store/3s7kf066dpky9rs59y8nl6dwd7iz3kib-jsonc-grammar-0.0.0+rev=02b0165/parser
 
 objc.so -> /nix/store/dp3lyz4h2i69mmqpwyp16f53fjizhd4z-objc-grammar-0.0.0+rev=62e61b6/parser
 
 No queries in sight, and yet it DEFINITELY can find the treesitter queries according to checkhealth, all my highlighting and related stuff to queries works in every filetype I have used, it seems to work

If you follow those symlinks, there are queries in there, my theory is that it is following the symlinks
 
 Its weird that it was able to find them before, because they were not copied over, but it could in fact find them
