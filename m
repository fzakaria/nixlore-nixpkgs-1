From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Fri, 24 May 2024 05:34:42 +0000
Message-ID: <301472.c2128565491@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2128565491
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about having a 2-level merging system? First merge all the non-`apply` options. Then we treat apply itself like an option (with `mkDefault`s, `mkOverride`s, and `mkForce`s), and only apply one. Then those who want composition can set `apply.apply`. We could even add a `mkPrecedence` to `lib` to allow the creation of an arbitrarily large attrset tower of `apply`s for those who need the increased composability.

i.e.
```
mkPrecedence = n: applyFunc:
    assert n >= 1
    assert (typeOf n == "int")
    if n==1 then
        { apply = applyFunc }
    else
        { apply = mkPrecedence (n-1) applyFunc }
```
This way, it becomes unambiguous which `apply` is applied first, throwing when that is not possible like our `mkOption` system does.
