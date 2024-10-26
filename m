From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql_17: init at 17.0
Date: Sat, 26 Oct 2024 13:04:26 +0000
Message-ID: <351253.c2439576245@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253#issuecomment-2439576245
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a different hash for plr:
> [...]
> Do you still have the old one so we can investigate what has changed?

Uh, nice catch.

Seems like they force pushed the tag, because of a CI failure:

https://github.com/postgres-plr/plr/commits/REL8_4_7/

I certainly obtained my hash before October 9, so that last commit is new.

For the last two commits I get those hashes now:

```nix
    rev = "ae75fe46aa3d8a2401cc1641ecaf6a31800163b8";
    sha256 = "sha256-IlVGqzgJc/B0RrPB3k3UFLVfgXKB9j9FZP3/uJQiTUc=";

    rev = "3640a858b3798311ffc90f21c0c3690b046522ac";
    sha256 = "sha256-PdvFEmtKfLT/xfaf6obomPR5hKC9F+wqpfi1heBphRk=";
```

One of them matches your hash, but the other one... does **not** match mine. That's odd...
