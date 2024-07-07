From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nv-codec-headers: recreate under by-name"
Date: Sun, 07 Jul 2024 13:05:04 +0000
Message-ID: <325242.c2212443677@nixpkgs.nixlore.dev>
In-Reply-To: <325242@nixpkgs.nixlore.dev>
References: <325242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212443677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you have a `pkgs.sources` sitting somewhere in your config? While this does seem like it could cause a problem, we haven't encountered it yet (in Nixpkgs)?

I have a `sources` in my NixOS config, yes (and use Niv to pin dependencies), I define it in an overlay like this:

```
  sources = import ./sources.nix { inherit (super) system; };
```

… and use `sources.` in various places in my NixOS configuration.
