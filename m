From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang: add support for the `gcflags` attribute
Date: Wed, 17 Jan 2024 14:53:12 +0000
Message-ID: <277609.c1895975372@nixpkgs.nixlore.dev>
In-Reply-To: <277609@nixpkgs.nixlore.dev>
References: <277609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277609#issuecomment-1895975372
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could `GOFLAGS` be used instead here?

```nix
GOFLAGS = [
    "-gcflags='all=-N -l'"
];
```
should have the same effect, shouldn't it?

---

_On the general matter:_ I'm a fan of using the Go "-s -w" flags for stripping, but I agree that this shouldn't be done on the package level. Maybe we could move it into the builder, set it by default and remove it when `dontStrip = true` is set? I've recently added some filtering to ldflags (https://github.com/NixOS/nixpkgs/pull/276685), I think handling of stripping could be done in a similar way. I can also help with this change if wanted. :)
