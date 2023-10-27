From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Fri, 27 Oct 2023 14:24:43 +0000
Message-ID: <262669.c1783008102@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#issuecomment-1783008102
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 after [some more thought](https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1782231870), I think the updater script can be made to work with the current big file as is, by ignoring "DO NOT EDIT" ;) and updating the url and hash in `default.nix` directly for any single package. Then the perl script is only used for updating the nix expression in general (as you did to great benefit) and the updater script can be used for just updating the versions.

I personally still don't prefer the current split between `default.nix` and `overrides.nix` and would like to see them merged. However, there seems to be sufficient benefit from having the generation script to manage 200 or so packages, so maybe we can let it be. Plus with the impending release of Plasma 6, I hope it will finally be the beginning of the end of x11 for majority of the users.
