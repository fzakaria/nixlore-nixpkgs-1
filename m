From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Wed, 13 Mar 2024 17:16:27 +0000
Message-ID: <293835.c1995050697@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#issuecomment-1995050697
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth, who introduced the `inherit` from lib pattern :)

I don't think I invented it; I just applied it in `lib` itself.

I feel ambivalent about more "qualified names", because we don't actually have a language module system such that "qualified names" are a thing and exactly equivalent to importing the thing directly.
Also the names of sublibraries can interfere:
```nix
withMetadata = fileset: fileset.unions [ ./package.yaml ./LICENSE fileset ];
```

The added structure can be nice, but also arbitrary. Where does `mapAttrsToList` go? If it's `attrsets` or `lists`, surely `listToAttrs` can't be in the same sublibrary, etc.
