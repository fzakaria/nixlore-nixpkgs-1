From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 20:16:48 +0000
Message-ID: <294347.c2008053810@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2008053810
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant 
> when I was new to nixpkgs, I found it fairly confusing to click "Source" on the search page and end up in nixpkgs. I guess this is how other distros (Arch, Debian) also work, it's not as if nixpkgs is unique in this regard, but it's not intuitive to necessarily show packaging concerns on the search page. And if we are doing so already, then I don't see the scope creep of showing yet another useful link with relevance to packaging (and disambiguating them properly, e.g. "nixpkgs source" vs "upstream source" or such).

this exact disambiguation is one of the reasons i didn't name it something like `sourceCode`.

i think if you just put an "upstream repository" link next to the links in the search results that would be fine, but i suppose that's a problem for another time.

> Mirrors exist to at least increase availability; if one repo is down, I'd still like to be able to view the source.

that's certainly a nice thought in theory, but here's what would be needed to be able to use it in practice:
1. the repository needs to have a mirror.  this is only really common for popular projects.
2. package maintainers need to manually add and maintain a list of available mirrors.  there is `mirrorsFile`, but i don't think it's available at runtime.
3. the repository needs to go down
4. you need to be able to find the url of that mirror, either by manually checking the derivation file, or by it somehow being presented on serach.nixos.org (which doesn't even handle multiple `homepage` values currently)

is it worth the effort to do all that just so you don't have to use the wayback machine or search "PACKAGE_NAME source code mirror"?

it would be a fairly simple change to make check-meta allow multiple values, but i'm mostly concerned about the additional work that it will require in search.nixos.org (mainly in figuring out how to display multiple repos)
