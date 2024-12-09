From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Mon, 09 Dec 2024 17:51:18 +0000
Message-ID: <360771.r2471460705@nixpkgs.nixlore.dev>
In-Reply-To: <360771@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#pullrequestreview-2471460705
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should be able to give this a thorough review this week. Thank you for your patience with the silence so far, @wolfgangwalther.

The interface I expected for `replaceVarsWith` was an [adapted `stdenv.mkDerivation`](https://github.com/NixOS/nixpkgs/pull/234651), rather than a function of three arguments. I'm open to a function of three arguments, but I need to wrap my head around it.

The short version I had in mind was:

```
{ replaceVarsWith }:

path: attrs:

replaceVarsWith {
  src = path;
  replacements = attrs;
}
```

It's sort of fundamentally odd to me for a `With` variant to have anything other than one attrset as its input. 

Regarding #360576, it's sort of a brute-force approach, and I don't like it as much as I like a general-purpose `replaceVarsWith`.
