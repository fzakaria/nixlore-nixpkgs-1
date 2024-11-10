From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: move to by-name; clean derivation
Date: Sun, 10 Nov 2024 20:35:50 +0000
Message-ID: <355032.r2425844689@nixpkgs.nixlore.dev>
In-Reply-To: <355032@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032#pullrequestreview-2425844689
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add to this:
https://github.com/NixOS/nixpkgs/blob/23200937042bc534e15277654ae02da8c8c41fb5/pkgs/by-name/lu/lua-language-server/package.nix#L53-L56

```bash
      sed -i compile/ninja/macos.ninja \
        -e '/c++/s,$cc,clang++,' \
        -e '/test.lua/s,= .*,= true,' \
        -e '/ldl/s,$cc,clang++,' \
        -e '/ditto/s,ditto,cp -r,'
```

or we could add `rsync` as a dependency if we really need the extra metadata? Not too familiar with ditto.
