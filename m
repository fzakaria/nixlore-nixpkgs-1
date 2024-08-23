From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.8.0
Date: Fri, 23 Aug 2024 19:43:07 +0000
Message-ID: <336799.c2307710390@nixpkgs.nixlore.dev>
In-Reply-To: <336799@nixpkgs.nixlore.dev>
References: <336799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336799#issuecomment-2307710390
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me, and in my draft I prepared yesterday (but didn't submit as I fell asleep) I had to add the following:

```
  preConfigure = ''
    export HOME=$(pwd)/.home
    mkdir -p $HOME
  '';
```

This is again not a nice solution, though sadly a necessity, as the lockfile refers to itself still as `0.7.0-dev`.
