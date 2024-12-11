From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 11 Dec 2024 23:02:00 +0000
Message-ID: <347222.c2537378156@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2537378156
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, ok interesting, that makes sense. And i guess people are not that big of a fan of making -bin packages.

Sometimes you will see both the build package and a `-bin` version of the package (like with `jaxlib`).

Maybe there is a potential solution so everyone would be happy with: offload the package building & nix packaging onto the zen-browser team. Create a flake on their repo, which packages the browser, so folks interested in it, can get it from there. I am using this to get nightly builds from [helix](https://github.com/helix-editor/helix/blob/master/flake.nix) and [wezterm](https://github.com/wez/wezterm/blob/main/nix/flake.nix), and those projects go even further and offer cached builds on cachix! If the zen team isn't keen on offering their resources to build this for nix again, one could also package their binary release for now :)

The only thing needed to do, is to convince the zen team, to incorporate the flake into their project (with all of the packaging stuff around it), and have some ppl be willing to maintain it if it breaks, but it seems that there are a few folks eagirly working on it!

And yeah, I am aware of https://github.com/zen-browser/desktop/issues/78, but maybe they will consider it again. Or plan B, someone offers a repo, like the one from @Eveeifyeve :)
