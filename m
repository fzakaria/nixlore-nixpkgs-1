From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: volk
Date: Sun, 21 Jul 2024 08:04:41 +0000
Message-ID: <328717.c2241518801@nixpkgs.nixlore.dev>
In-Reply-To: <328717@nixpkgs.nixlore.dev>
References: <328717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328717#issuecomment-2241518801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey so this is indeed only an aarch64-darwin issue, because of [this](https://github.com/NixOS/nixpkgs/blob/716331fb51dea939278290ea2b22f5a47cb46104/pkgs/top-level/all-packages.nix#L7540-L7544):

```nix
  volk = if (stdenv.isDarwin && stdenv.isAarch64) then
    (callPackage ../development/libraries/volk/2.5.0.nix { })
  else
    (callPackage ../development/libraries/volk { })
  ;
```

Ideally we should remove the volk 2.5 expression, and use the same volk version 3 in all platforms. I wrote the lines quoted above in the past to deal with issues discussed here:

https://github.com/NixOS/nixpkgs/pull/160152

While I don't have an aarch64-darwin machine available to debug such failures, and only have the PRs CI which is very slow for such testings... If you have the patience to debug this on your platform, it'd be great.
