From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 13 Sep 2024 11:47:26 +0000
Message-ID: <335342.c2348765589@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2348765589
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I also found to be quite fast, especially w.r.t. to update is using nix's shallow clone feature:

```
    nixpkgs.url = "git+https://github.com/Mic92/nixpkgs?shallow=1";
```

I haven't bench-marked yet in depth but it feels to me that it also copies faster to the next store than the tarball cache.
