From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 23 Apr 2025 16:15:45 +0000
Message-ID: <382902.c2824835192@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2824835192
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that getting this merged is not that easy and I will just need to rely on installing it from homebrew instead. This is a bit sad since I would really want to use nix more not less.

Until it's merged you can use an [overlay](https://wiki.nixos.org/wiki/Overlays), e.g. something like this

```
(final: prev: {
  age-plugin-se = final.callPackage ./path/to/age-plugin-se/package.nix { };
})
```

Then simply use `age-plugin-se` like a normal package name everywhere else in Nix (where the overlay is applied, of course)
