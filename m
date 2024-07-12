From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Fri, 12 Jul 2024 19:15:50 +0000
Message-ID: <322600.c2226215579@nixpkgs.nixlore.dev>
In-Reply-To: <322600@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#issuecomment-2226215579
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering my own question
> ❓ How a package under pkgs/by-name enforce use of darwin.apple_sdk_11_0?

It seems the following does the trick:

```nix
  stdenv' = if stdenv.isDarwin && stdenv.isx86_64
    then overrideSDK stdenv "11.0"
    else stdenv;
```

I'll update #326598 because the PR seems to me more appropriate to address this…
