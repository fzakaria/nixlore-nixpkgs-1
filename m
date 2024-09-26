From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: fix timeline option types
Date: Thu, 26 Sep 2024 17:01:07 +0000
Message-ID: <327418.c2377485716@nixpkgs.nixlore.dev>
In-Reply-To: <327418@nixpkgs.nixlore.dev>
References: <327418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327418#issuecomment-2377485716
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor bikeshedding: technically the most correct type definition would be something like:
```
    lib.types.ints.unsigned
    (lib.types.strMatching "[[:digit:]]+(\-[[:digit:]]+)?" // {
      description = "string containing either a number or a range";
      descriptionClass = "conjunction";
    })
```

Which makes things explicit without having to look at `git blame`. Would this be worthwhile?
