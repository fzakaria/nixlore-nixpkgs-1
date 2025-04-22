From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Tue, 22 Apr 2025 18:14:39 +0000
Message-ID: <400381.c2822111944@nixpkgs.nixlore.dev>
In-Reply-To: <400381@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#issuecomment-2822111944
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixpkgs-manual derivation seems to explicitly move from index.html to manual.html...
> 
> that seems wrong? (at least without patching references of index.html to manual.html). Not sure why it does that. 
> 
> https://github.com/NixOS/nixpkgs/blob/29662380daddf1bdf7cc3cf48c4fed04e574602d/doc/doc-support/package.nix#L100

This indeed looks very wrong. I fixed it in the linked sub-issue's PR (#400816), because the derivation just does not work for the time being. I don't understand what was the thought process behind it, as you cannot even parametrize it / there is no `postInstall` available in the derivation..

> Is it only really meant to be served with the _name_ index.html, remapped in a webserver or something?

You can generate it with `nixos-render-doc` to output the html to `manual.html`, but that does not build because it breaks `references.json`. I think this is the reason why the previous contributor moved it after generating it, but this just makes it not work since the anchors aren't updated accordingly. I couldn't find a place where `nixpkgs-manual` is used even within `nixpkgs`, which is why I'm suggesting just updating the path to `index.html` instead.
