From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c-blosc2: init at 2.13.2, python3Packages.blosc2: 2.3.2 -> 2.5.1
Date: Sat, 10 Feb 2024 02:23:38 +0000
Message-ID: <287081.c1936818264@nixpkgs.nixlore.dev>
In-Reply-To: <287081@nixpkgs.nixlore.dev>
References: <287081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287081#issuecomment-1936818264
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm neither of those really feel appropriate here.

I'd expect this to work out just fine:

```nix
  inherit (callPackages ../development/libraries/c-biosc { })
    c-biosc c-biosc2;
```

Or is there a problem with this?

> Have you considered the ghetto option of simply making the checker ignore any attrnames ending in a digit?

I have considered it, but it feels like a hack, which I'm really not fond of!

It's actually really interesting to have this restriction, because it highlights the problem of multiple package versions and encourages exploration of better solutions.

Even the above recommendation already has the benefit of being explicit about multiple attributes coming from the same source, which is a step in the right direction for future improvements.
