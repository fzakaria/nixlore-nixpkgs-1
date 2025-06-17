From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 11:39:24 +0000
Message-ID: <414495.c2980029213@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2980029213
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YievCkim This doesn't really belong here and is in general hard to tell because we know nothing about your setup. But in general:

```nix
let nipkgsElmFix = fetchFromGithub { ....this is the revision };
in (import nixpkgsElmFix {}).elmPackages.elm
```

See https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs

here is one example from my old repo (pre flakes) https://github.com/turboMaCk/planning-game/blob/e505701295ffb9e2fcd6b417d17f31db83d15c97/default.nix#L2-L7

If you're using flake use flake way to do this. There is no black magic. Just get the version of nixpkgs you want to get in a way that makes sense to get in your setup.
