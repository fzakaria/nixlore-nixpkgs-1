From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 19 Jul 2025 15:08:41 +0000
Message-ID: <412029.c3092400309@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3092400309
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think that we agree that KDL would belong in the non-nix representable category
> 
> now, the format `jsonkdl` expects that the `node` function here converts to is just json/nix, meaning we can represent it as such - tho it may be more verbose than using the helper functions here.
> 
> to qualify your statement then, would it be closer maybe to say the challenges lie in merging specifically?

It would yes. Especially since, how we mentioned before, we also need to keep the order intact (and I don't think this is something that can be done with nix attrsets), which means that we'd pretty much have to use a list as the input, as we're doing right now. If we cannot take an attrset as input, can we really make it a `pkgs.formats` entry?

Especially since we might have to add extra underscore attributes to disambiguate, I feel like it just goes against what the manual states.
